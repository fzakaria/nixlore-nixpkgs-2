From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Sat, 01 Oct 2022 18:59:37 +0000
Message-ID: <193697.c1264452355@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1264452355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is still a hidden coupling. Applying the following patch:

```patch
--- a/pkgs/development/libraries/libgtkflow3/default.nix
+++ b/pkgs/development/libraries/libgtkflow3/default.nix
@@ -32,6 +32,14 @@ stdenv.mkDerivation rec {
     "-Denable_gflow=false"
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "subdir('libgflow')" "if get_option('enable_gflow')
+      subdir('libgflow')
+    endif"
+    rm -r libgflow
+  '';
+
   meta = with lib; {
     description = "Flow graph widget for GTK 3";
     homepage = "https://notabug.org/grindhold/libgtkflow";
```

I get

```
libgtkflow3/meson.build:26:0: ERROR: Unknown variable "gflow_inc".
```
