From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exifprobe: init at unstable-2018-06-19
Date: Wed, 28 Oct 2020 01:09:19 +0000
Message-ID: <101822.rc513120816@nixpkgs.nixlore.dev>
In-Reply-To: <101822.rc512521876@nixpkgs.nixlore.dev>
References: <101822@nixpkgs.nixlore.dev> <101822.rc512521876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101822#discussion_r513120816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/exifprobe/default.nix b/pkgs/tools/graphics/exifprobe/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "ce1ea2bc3dbbe8092b26f41cd89831cafe633d69";
> +    sha256 = "1c1fhc0v1m452lgnfcijnvrc0by06qfbhn3zkliqi60kv8l2isbp";
> +  };
> +
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    mv $out/usr/bin $out/bin

```diff
diff --git a/pkgs/tools/graphics/exifprobe/default.nix b/pkgs/tools/graphics/exifprobe/default.nix
index 93a9be58b72a..315f1230de7c 100644
--- a/pkgs/tools/graphics/exifprobe/default.nix
+++ b/pkgs/tools/graphics/exifprobe/default.nix
@@ -16,8 +16,10 @@ stdenv.mkDerivation rec {
   installFlags = [ "DESTDIR=$(out)" ];

   postInstall = ''
-    mv $out/usr/bin $out/bin
-    mv $out/usr/share $out/share
+    install -Dm755 $out/usr/bin/exifprobe -t $out/bin
+    install -Dm755 $out/usr/bin/exifgrep -t $out/bin
+    install -Dm644 $out/usr/share/man/man1/exifprobe.1 -t $out/share/man/man1
+    install -Dm644 $out/usr/share/man/man1/exifgrep.1 -t $out/share/man/man1
     rm -r $out/usr
   '';
```
