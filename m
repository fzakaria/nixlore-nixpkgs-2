From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chrootenv: ignore SIGINT while waiting for child
Date: Thu, 13 Aug 2020 18:19:04 +0000
Message-ID: <95360.patch.dd1db5cb43f1@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360/commits/dd1db5cb43f11745170f4353b28819ab9698cd8c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows child processes (e.g. gdb) to be use ctrl-c in a chrootenv without
chrootenv being terminated.
---
 .../build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c b/pkgs/build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c
index c109d7297e17..79a92a6edd25 100644
--- a/pkgs/build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c
+++ b/pkgs/build-support/build-fhsenv-chroot/chrootenv/src/chrootenv.c
@@ -155,6 +155,8 @@ int main(gint argc, gchar **argv) {
   else {
     int status;
 
+    fail_if(signal(SIGINT, SIG_IGN) == SIG_ERR);
+
     fail_if(waitpid(cpid, &status, 0) != cpid);
     fail_if(rmdir(prefix));
 
