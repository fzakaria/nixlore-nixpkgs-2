From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: fix by adding libxml2
Date: Tue, 08 Sep 2020 20:43:00 +0000
Message-ID: <97472.patch.2c8b60c11e22@nixpkgs.nixlore.dev>
In-Reply-To: <97472@nixpkgs.nixlore.dev>
References: <97472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97472/commits/2c8b60c11e222d89d5baf46e0488c261e19433a7
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unity 2020 fails with

```
[pid 15745] openat(AT_FDCWD, "/home/maciej/Unity/Hub/Editor/2020.1.4f1/Editor/Data/Tools/libxml2.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 15745] openat(AT_FDCWD, "/home/maciej/Unity/Hub/Editor/2020.1.4f1/Editor/libxml2.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

Adding libxml2 fixes this
---
 pkgs/development/tools/unityhub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 7e62aaf4088d..1f06b6b9a3c0 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -14,6 +14,8 @@ in appimageTools.wrapType2 rec {
     libXcomposite libXext libXrandr libXtst libSM libICE libxcb
 
     libselinux pciutils libpulseaudio
+
+    libxml2
   ]);
 
   profile = ''
