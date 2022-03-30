From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager broken on macOS
Date: Wed, 30 Mar 2022 02:27:30 +0000
Message-ID: <166348.c1082552212@nixpkgs.nixlore.dev>
In-Reply-To: <166348@nixpkgs.nixlore.dev>
References: <166348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166348#issuecomment-1082552212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe like so:

```patch
diff --git a/pkgs/tools/misc/yubikey-manager/default.nix b/pkgs/tools/misc/yubikey-manager/default.nix
index 66fd783a00e..b4e3f7ea50d 100644
--- a/pkgs/tools/misc/yubikey-manager/default.nix
+++ b/pkgs/tools/misc/yubikey-manager/default.nix
@@ -1,4 +1,4 @@
-{ python3Packages, fetchFromGitHub, lib, yubikey-personalization, libu2f-host, libusb1, procps }:
+{ stdenv, python3Packages, fetchFromGitHub, lib, yubikey-personalization, libu2f-host, libusb1, procps }:
 
 python3Packages.buildPythonPackage rec {
   pname = "yubikey-manager";
@@ -12,11 +12,17 @@ python3Packages.buildPythonPackage rec {
     sha256 = "sha256-OszXOu/NhoX4WutsT4Z1LsY54KTOWRKt13yDo2fzDbA=";
   };
 
-  postPatch = ''
+  postPatch = let
+    pkill = if stdenv.isDarwin then
+      "/usr/bin/pkill"
+    else
+      "${procps}/bin/pkill";
+  in
+  ''
     substituteInPlace pyproject.toml \
       --replace 'cryptography = "^2.1 || ^3.0"' 'cryptography = "*"'
     substituteInPlace "ykman/pcsc/__init__.py" \
-      --replace 'pkill' '${procps}/bin/pkill'
+      --replace 'pkill' '${pkill}'
   '';
 
   nativeBuildInputs = with python3Packages; [ poetry-core ];
```

cc @Lassulus @pinpox @benley
