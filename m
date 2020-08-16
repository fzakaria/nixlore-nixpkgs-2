From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 19:34:01 +0000
Message-ID: <95574.rc471149533@nixpkgs.nixlore.dev>
In-Reply-To: <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471149533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13nw1mkdib14430r21mj352v62vi546vf184vyhxm7yjjygyra1w";
> +  };
> +
> +  patches = [
> +    # Use pkg-config to correctly locate library paths
> +    # (written while creating this derivation)
> +    ./0000-use-pkg-config.patch

This seems to work too:

```diff
--- a/pkgs/applications/graphics/qosmic/default.nix
+++ b/pkgs/applications/graphics/qosmic/default.nix
@@ -25,9 +25,6 @@ mkDerivation rec {
   };
 
   patches = [
-    # Use pkg-config to correctly locate library paths
-    # (written while creating this derivation)
-    ./0000-use-pkg-config.patch
     # Allow overriding PREFIX (to install to $out,
     # written while creating this derivation)
     # https://github.com/bitsed/qosmic/pull/39
@@ -56,6 +53,11 @@ mkDerivation rec {
     libjpeg
   ];
 
+  qmakeFlags = [
+    # Use pkg-config to correctly locate library paths
+    "-config" "link_pkgconfig"
+  ];
+
   meta = with lib; {
     description = "A cosmic recursive flame fractal editor";
     homepage = "https://github.com/bitsed/qosmic";
```
