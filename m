From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libredirect: add tests for port-remapping mode
Date: Mon, 22 Nov 2021 22:00:07 +0000
Message-ID: <147054.patch.1fe2f66f5abb@nixpkgs.nixlore.dev>
In-Reply-To: <147054@nixpkgs.nixlore.dev>
References: <147054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147054/commits/1fe2f66f5abbf48193463d6b9186d35540afb2d3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/libredirect/default.nix    |  13 +-
 pkgs/build-support/libredirect/test-files.c   |  78 ++++
 pkgs/build-support/libredirect/test-sockets.c | 396 ++++++++++++++++++
 pkgs/build-support/libredirect/test.c         |  78 ----
 4 files changed, 484 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/build-support/libredirect/test-files.c
 create mode 100644 pkgs/build-support/libredirect/test-sockets.c
 delete mode 100644 pkgs/build-support/libredirect/test.c

diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
index f87c6d23dd79..d7a256643807 100644
--- a/pkgs/build-support/libredirect/default.nix
+++ b/pkgs/build-support/libredirect/default.nix
@@ -6,7 +6,8 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     cp ${./libredirect.c} libredirect.c
-    cp ${./test.c} test.c
+    cp ${./test-files.c} test-files.c
+    cp ${./test-sockets.c} test-sockets.c
   '';
 
   libName = "libredirect" + stdenv.targetPlatform.extensions.sharedLibrary;
@@ -22,7 +23,8 @@ stdenv.mkDerivation rec {
       libredirect.c
 
     if [ -n "$doInstallCheck" ]; then
-      $CC -Wall -std=c99 -O3 test.c -o test
+      $CC -Wall -std=c99 -O3 test-files.c -o test-files
+      $CC -Wall -std=c99 -O3 test-sockets.c -o test-sockets
     fi
 
     runHook postBuild
@@ -56,7 +58,12 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     (
       source "$hook/nix-support/setup-hook"
-      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true" ./test
+      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true" ./test-files
+
+      ./test-sockets occupy-ports &
+      OCCUPY_PID="$!"
+      NIX_PORT_REMAP_SEED="$RANDOM" ./test-sockets
+      kill $OCCUPY_PID
     )
   '';
 
diff --git a/pkgs/build-support/libredirect/test-files.c b/pkgs/build-support/libredirect/test-files.c
new file mode 100644
index 000000000000..bf927c9ec1e0
--- /dev/null
+++ b/pkgs/build-support/libredirect/test-files.c
@@ -0,0 +1,78 @@
+#include <assert.h>
+#include <fcntl.h>
+#include <spawn.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+
+#define TESTPATH "/foo/bar/test"
+#define SUBTEST "./test-files sub"
+
+extern char **environ;
+
+void test_spawn(void) {
+    pid_t pid;
+    int ret;
+    posix_spawn_file_actions_t file_actions;
+    char *argv[] = {"true", NULL};
+
+    assert(posix_spawn_file_actions_init(&file_actions) == 0);
+
+    ret = posix_spawn(&pid, TESTPATH, &file_actions, NULL, argv, environ);
+
+    assert(ret == 0);
+    assert(waitpid(pid, NULL, 0) != -1);
+}
+
+void test_execv(void) {
+    char *argv[] = {"true", NULL};
+    assert(execv(TESTPATH, argv) == 0);
+}
+
+void test_system(void) {
+    assert(system(TESTPATH) == 0);
+}
+
+void test_subprocess(void) {
+    assert(system(SUBTEST) == 0);
+}
+
+int main(int argc, char *argv[])
+{
+    FILE *testfp;
+    int testfd;
+    struct stat testsb;
+
+    testfp = fopen(TESTPATH, "r");
+    assert(testfp != NULL);
+    fclose(testfp);
+
+    testfd = open(TESTPATH, O_RDONLY);
+    assert(testfd != -1);
+    close(testfd);
+
+    assert(access(TESTPATH, X_OK) == 0);
+
+    assert(stat(TESTPATH, &testsb) != -1);
+
+    test_spawn();
+    test_system();
+
+    // Only run subprocess if no arguments are given
+    // as the subprocess will be called without argument
+    // otherwise we will have infinite recursion
+    if (argc == 1) {
+        test_subprocess();
+    }
+
+    test_execv();
+
+    /* If all goes well, this is never reached because test_execv() replaces
+     * the current process.
+     */
+    return 0;
+}
diff --git a/pkgs/build-support/libredirect/test-sockets.c b/pkgs/build-support/libredirect/test-sockets.c
new file mode 100644
index 000000000000..2f7fbd272958
--- /dev/null
+++ b/pkgs/build-support/libredirect/test-sockets.c
@@ -0,0 +1,396 @@
+#include <assert.h>
+#include <string.h>
+#include <stdlib.h>
+#include <unistd.h>
+
+#include <netinet/in.h>
+#include <sys/socket.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+
+#define SERVER_PORT 4321
+#define CLIENT_PORT 5432
+
+#define PAYLOAD0 "bananas"
+#define PAYLOAD1 "pineapples"
+
+
+// like system(), but non-blocking
+static pid_t system_nonblock(const char* command) {
+    pid_t pid = fork();
+    if (pid)
+        // parent process
+        return pid;
+
+    // child process
+    assert(execl("/bin/sh", "sh", "-c", command, (char *) NULL) != -1);
+    return 0; // not really
+}
+
+
+static void test_tcp(void) {
+    int listen_socket = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
+    assert(listen_socket >= 0);
+
+    //
+    // test bind
+    //
+
+    struct sockaddr_in my_addr;
+    memset(&my_addr, 0, sizeof my_addr);
+    my_addr.sin_family = AF_INET;
+    my_addr.sin_port = htons(SERVER_PORT);
+    my_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(bind(
+        listen_socket,
+        (struct sockaddr *)&my_addr,
+        sizeof my_addr
+    ) == 0);
+    assert(listen(listen_socket, 2) == 0);
+
+    //
+    // test getsockname
+    //
+
+    memset(&my_addr, 0, sizeof my_addr);
+    socklen_t my_addr_len = sizeof my_addr;
+    assert(getsockname(
+        listen_socket,
+        (struct sockaddr *)&my_addr,
+        &my_addr_len
+    ) == 0);
+
+    assert(my_addr_len == sizeof my_addr);
+    assert(my_addr.sin_family == AF_INET);
+    assert(my_addr.sin_port == htons(SERVER_PORT));
+    assert(my_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    pid_t child_pid = system_nonblock("./test-sockets tcp-client");
+
+    //
+    // test accept
+    //
+
+    struct sockaddr_in incoming_addr;
+    memset(&incoming_addr, 0, sizeof incoming_addr);
+    socklen_t incoming_addr_len = sizeof incoming_addr;
+    int conn_socket = accept(
+        listen_socket,
+        (struct sockaddr *)&incoming_addr,
+        &incoming_addr_len
+    );
+    assert(conn_socket >= 0);
+    assert(incoming_addr_len == sizeof incoming_addr);
+
+    assert(incoming_addr.sin_family == AF_INET);
+    assert(incoming_addr.sin_port == htons(CLIENT_PORT));
+    assert(incoming_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    //
+    // test recvfrom
+    //
+
+    char in_buffer[16];
+    memset(&in_buffer, 0xff, sizeof in_buffer);
+    memset(&incoming_addr, 0, sizeof incoming_addr);
+    incoming_addr_len = sizeof incoming_addr;
+    assert(recvfrom(
+        conn_socket,
+        &in_buffer,
+        sizeof in_buffer,
+        0,
+        (struct sockaddr *)&incoming_addr,
+        &incoming_addr_len
+    ) == sizeof PAYLOAD0);
+    assert(strncmp(PAYLOAD0, in_buffer, sizeof in_buffer) == 0);
+    assert(incoming_addr_len == 0);
+
+    int wstatus;
+    assert(waitpid(child_pid, &wstatus, 0) != -1);
+    assert(WIFEXITED(wstatus));
+    assert(WEXITSTATUS(wstatus) == 0);
+}
+
+
+static void test_tcp_client(void) {
+    int _socket = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
+    assert(_socket >= 0);
+
+    //
+    // test bind
+    //
+
+    struct sockaddr_in my_addr;
+    memset(&my_addr, 0, sizeof my_addr);
+    my_addr.sin_family = AF_INET;
+    my_addr.sin_port = htons(CLIENT_PORT);
+    my_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(bind(_socket, (struct sockaddr *)&my_addr, sizeof my_addr) == 0);
+
+    //
+    // test connect
+    //
+
+    struct sockaddr_in dest_addr;
+    memset(&dest_addr, 0, sizeof dest_addr);
+    dest_addr.sin_family = AF_INET;
+    dest_addr.sin_port = htons(SERVER_PORT);
+    dest_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(connect(_socket, (struct sockaddr *)&dest_addr, sizeof dest_addr) == 0);
+
+    //
+    // test sendto
+    //
+
+    assert(sendto(
+        _socket,
+        PAYLOAD0,
+        sizeof PAYLOAD0,
+        0,
+        NULL,
+        0
+    ) == sizeof PAYLOAD0);
+
+    //
+    // test getsockname
+    //
+
+    memset(&my_addr, 0, sizeof my_addr);
+    socklen_t my_addr_len = sizeof my_addr;
+    assert(getsockname(
+        _socket,
+        (struct sockaddr *)&my_addr,
+        &my_addr_len
+    ) == 0);
+
+    assert(my_addr_len == sizeof my_addr);
+    assert(my_addr.sin_family == AF_INET);
+    assert(my_addr.sin_port == htons(CLIENT_PORT));
+    assert(my_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    exit(0);
+}
+
+
+static void test_udp(void) {
+    int _socket = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
+    assert(_socket >= 0);
+
+    //
+    // test bind
+    //
+
+    struct sockaddr_in my_addr;
+    memset(&my_addr, 0, sizeof my_addr);
+    my_addr.sin_family = AF_INET;
+    my_addr.sin_port = htons(SERVER_PORT);
+    my_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(bind(
+        _socket,
+        (struct sockaddr *)&my_addr,
+        sizeof my_addr
+    ) == 0);
+
+    //
+    // test getsockname
+    //
+
+    memset(&my_addr, 0, sizeof my_addr);
+    socklen_t my_addr_len = sizeof my_addr;
+    assert(getsockname(
+        _socket,
+        (struct sockaddr *)&my_addr,
+        &my_addr_len
+    ) == 0);
+
+    assert(my_addr_len == sizeof my_addr);
+    assert(my_addr.sin_family == AF_INET);
+    assert(my_addr.sin_port == htons(SERVER_PORT));
+    assert(my_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    pid_t child_pid = system_nonblock("./test-sockets udp-client");
+
+    //
+    // test recvfrom
+    //
+
+    struct sockaddr_in incoming_addr;
+    memset(&incoming_addr, 0, sizeof incoming_addr);
+    socklen_t incoming_addr_len = sizeof incoming_addr;
+    char in_buffer[16];
+    memset(&in_buffer, 0xff, sizeof in_buffer);
+    assert(recvfrom(
+        _socket,
+        &in_buffer,
+        sizeof in_buffer,
+        0,
+        (struct sockaddr *)&incoming_addr,
+        &incoming_addr_len
+    ) == sizeof PAYLOAD0);
+    assert(strncmp(PAYLOAD0, in_buffer, sizeof in_buffer) == 0);
+    assert(incoming_addr_len == sizeof incoming_addr);
+
+    assert(incoming_addr.sin_family == AF_INET);
+    assert(incoming_addr.sin_port == htons(CLIENT_PORT));
+    assert(incoming_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    //
+    // test recvmsg
+    //
+
+    memset(&incoming_addr, 0, sizeof incoming_addr);
+    memset(&in_buffer, 0xff, sizeof in_buffer);
+    struct iovec _iov;
+    memset(&_iov, 0, sizeof _iov);
+    _iov.iov_base = &in_buffer;
+    _iov.iov_len = sizeof in_buffer;
+    struct msghdr _msg;
+    memset(&_msg, 0, sizeof _msg);
+    _msg.msg_name = &incoming_addr;
+    _msg.msg_namelen = sizeof incoming_addr;
+    _msg.msg_iov = &_iov;
+    _msg.msg_iovlen = 1;
+
+    assert(recvmsg(
+        _socket,
+        &_msg,
+        0
+    ) == sizeof PAYLOAD1);
+    assert(strncmp(PAYLOAD1, in_buffer, sizeof in_buffer) == 0);
+    assert(_msg.msg_namelen == sizeof incoming_addr);
+
+    assert(incoming_addr.sin_family == AF_INET);
+    assert(incoming_addr.sin_port == htons(CLIENT_PORT));
+    assert(incoming_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    int wstatus;
+    assert(waitpid(child_pid, &wstatus, 0) != -1);
+    assert(WIFEXITED(wstatus));
+    assert(WEXITSTATUS(wstatus) == 0);
+}
+
+
+static void test_udp_client(void) {
+    int _socket = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
+    assert(_socket >= 0);
+
+    //
+    // test bind
+    //
+
+    struct sockaddr_in my_addr;
+    memset(&my_addr, 0, sizeof my_addr);
+    my_addr.sin_family = AF_INET;
+    my_addr.sin_port = htons(CLIENT_PORT);
+    my_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(bind(_socket, (struct sockaddr *)&my_addr, sizeof my_addr) == 0);
+
+    //
+    // test sendto
+    //
+
+    struct sockaddr_in dest_addr;
+    memset(&dest_addr, 0, sizeof dest_addr);
+    dest_addr.sin_family = AF_INET;
+    dest_addr.sin_port = htons(SERVER_PORT);
+    dest_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+    assert(sendto(
+        _socket,
+        PAYLOAD0,
+        sizeof PAYLOAD0,
+        0,
+        (struct sockaddr *)&dest_addr,
+        sizeof dest_addr
+    ) == sizeof PAYLOAD0);
+
+    //
+    // test getsockname
+    //
+
+    memset(&my_addr, 0, sizeof my_addr);
+    socklen_t my_addr_len = sizeof my_addr;
+    assert(getsockname(
+        _socket,
+        (struct sockaddr *)&my_addr,
+        &my_addr_len
+    ) == 0);
+
+    assert(my_addr_len == sizeof my_addr);
+    assert(my_addr.sin_family == AF_INET);
+    assert(my_addr.sin_port == htons(CLIENT_PORT));
+    assert(my_addr.sin_addr.s_addr == htonl(INADDR_LOOPBACK));
+
+    //
+    // test sendmsg
+    //
+
+    struct iovec _iov;
+    memset(&_iov, 0, sizeof _iov);
+    _iov.iov_base = PAYLOAD1;
+    _iov.iov_len = sizeof PAYLOAD1;
+    struct msghdr _msg;
+    memset(&_msg, 0, sizeof _msg);
+    _msg.msg_name = &dest_addr;
+    _msg.msg_namelen = sizeof dest_addr;
+    _msg.msg_iov = &_iov;
+    _msg.msg_iovlen = 1;
+
+    assert(sendmsg(
+        _socket,
+        &_msg,
+        0
+    ) == sizeof PAYLOAD1);
+
+    exit(0);
+}
+
+
+static void occupy_ports(void) {
+    const int socket_types[] = {SOCK_STREAM, SOCK_STREAM, SOCK_DGRAM, SOCK_DGRAM};
+    const int socket_protocols[] = {IPPROTO_TCP, IPPROTO_TCP, IPPROTO_UDP, IPPROTO_UDP};
+    const int ports[] = {SERVER_PORT, CLIENT_PORT, SERVER_PORT, CLIENT_PORT};
+    int sockets[4];
+
+    struct sockaddr_in my_addr;
+    memset(&my_addr, 0, sizeof my_addr);
+    my_addr.sin_family = AF_INET;
+    my_addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+
+    for (int i=0; i<4; i++) {
+        sockets[i] = socket(AF_INET, socket_types[i], socket_protocols[i]);
+        assert(sockets[i] >= 0);
+
+        my_addr.sin_port = htons(ports[i]);
+        assert(bind(
+            sockets[i],
+            (struct sockaddr *)&my_addr,
+            sizeof my_addr
+        ) == 0);
+        if (socket_types[i] == SOCK_STREAM)
+            assert(listen(sockets[i], 2) == 0);
+    }
+
+    sleep(9999999);
+}
+
+
+int main(int argc, char *argv[]) {
+    if (argc > 1) {
+        if (!strcmp(argv[1], "tcp-client")) {
+            test_tcp_client();
+        }
+        if (!strcmp(argv[1], "udp-client")) {
+            test_udp_client();
+        }
+        if (!strcmp(argv[1], "occupy-ports")) {
+            occupy_ports();
+        }
+        // execution shouldn't have reached here
+        return 7;
+    }
+
+    test_tcp();
+    test_udp();
+
+    return 0;
+}
diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
deleted file mode 100644
index 853f26bb5209..000000000000
--- a/pkgs/build-support/libredirect/test.c
+++ /dev/null
@@ -1,78 +0,0 @@
-#include <assert.h>
-#include <fcntl.h>
-#include <spawn.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <unistd.h>
-
-#include <sys/stat.h>
-#include <sys/types.h>
-#include <sys/wait.h>
-
-#define TESTPATH "/foo/bar/test"
-#define SUBTEST "./test sub"
-
-extern char **environ;
-
-void test_spawn(void) {
-    pid_t pid;
-    int ret;
-    posix_spawn_file_actions_t file_actions;
-    char *argv[] = {"true", NULL};
-
-    assert(posix_spawn_file_actions_init(&file_actions) == 0);
-
-    ret = posix_spawn(&pid, TESTPATH, &file_actions, NULL, argv, environ);
-
-    assert(ret == 0);
-    assert(waitpid(pid, NULL, 0) != -1);
-}
-
-void test_execv(void) {
-    char *argv[] = {"true", NULL};
-    assert(execv(TESTPATH, argv) == 0);
-}
-
-void test_system(void) {
-    assert(system(TESTPATH) == 0);
-}
-
-void test_subprocess(void) {
-    assert(system(SUBTEST) == 0);
-}
-
-int main(int argc, char *argv[])
-{
-    FILE *testfp;
-    int testfd;
-    struct stat testsb;
-
-    testfp = fopen(TESTPATH, "r");
-    assert(testfp != NULL);
-    fclose(testfp);
-
-    testfd = open(TESTPATH, O_RDONLY);
-    assert(testfd != -1);
-    close(testfd);
-
-    assert(access(TESTPATH, X_OK) == 0);
-
-    assert(stat(TESTPATH, &testsb) != -1);
-
-    test_spawn();
-    test_system();
-
-    // Only run subprocess if no arguments are given
-    // as the subprocess will be called without argument
-    // otherwise we will have infinite recursion
-    if (argc == 1) {
-        test_subprocess();
-    }
-
-    test_execv();
-
-    /* If all goes well, this is never reached because test_execv() replaces
-     * the current process.
-     */
-    return 0;
-}
