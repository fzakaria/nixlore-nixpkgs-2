From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Blackmagic Mini Panel hardware support not working
Date: Thu, 07 Apr 2022 19:09:01 +0000
Message-ID: <167389.c1092104767@nixpkgs.nixlore.dev>
In-Reply-To: <167389@nixpkgs.nixlore.dev>
References: <167389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167389#issuecomment-1092104767
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seems to make it find the panel library
```diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 5a3e76ffcaf..1ae595f7bf6 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -160,6 +160,10 @@ buildFHSUserEnv {
     #python3
   ];
 
+  extraBuildCommands = ''
+    tar -zf ${davinci}/share/panels/dvpanel-framework-linux-x86_64.tgz -C $out/usr/lib64 -x
+  '';
+
   runScript = "${bash}/bin/bash ${
     writeText "davinci-wrapper"
     ''
```
... but then it fails to dynamically link `libuuid.so.1`. Seems to just not look in the right place. I've tried to nudge it with LD_LIRBARY_PATH but no luck. Weird?

Here's where it is looking:
```
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/glibc-hwcaps/x86-64-v3/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/glibc-hwcaps/x86-64-v2/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/tls/x86_64/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/tls/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/tls/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/tls/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/x86_64/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/x86_64/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/nix/store/hbvq1160w7k0k0cfpmpd1hn3gf6apika-glibc-2.34-115/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/usr/lib64/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 163071] openat(AT_FDCWD, "/nix/store/hbvq1160w7k0k0cfpmpd1hn3gf6apika-glibc-2.34-115/lib/libuuid.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
```
... but the path that should actually work is `/usr/lib64/libuuid.so.1`. There are a lot of other libraries in that directory too. I wonder what is the right place to make it look there?
