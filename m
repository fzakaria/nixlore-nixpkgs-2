From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsirec: init at unstable-2019-03-03
Date: Fri, 30 Jul 2021 13:17:23 +0000
Message-ID: <131995.rc679917343@nixpkgs.nixlore.dev>
In-Reply-To: <131995.rc679575118@nixpkgs.nixlore.dev>
References: <131995@nixpkgs.nixlore.dev> <131995.rc679575118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131995#discussion_r679917343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lsirec/default.nix b/pkgs/os-specific/linux/lsirec/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "marcan";
> +    repo = "lsirec";
> +    rev = "2dfb6dc92649feb01a3ddcfd117d4a99098084f2";
> +    sha256 = "sha256-8v+KKjAJlJNpUT0poedRTQfPiDiwahrosXD35Bmh3jM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace sbrtool.py \

nix does not know which python it should use.

```diff
diff --git a/pkgs/os-specific/linux/lsirec/default.nix b/pkgs/os-specific/linux/lsirec/default.nix
index 2c015c30b15..1f0b5f8bc3f 100644
--- a/pkgs/os-specific/linux/lsirec/default.nix
+++ b/pkgs/os-specific/linux/lsirec/default.nix
@@ -15,9 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-8v+KKjAJlJNpUT0poedRTQfPiDiwahrosXD35Bmh3jM=";
   };
 
+  buildInputs = [ python3 ];
+
   postPatch = ''
-    substituteInPlace sbrtool.py \
-      --replace '/usr/bin/python3' '${python3}/bin/python'
+    patchShebangs sbrtool.py
   '';
 
   installPhase = ''
```
