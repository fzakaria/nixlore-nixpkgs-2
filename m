From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 16:27:05 +0000
Message-ID: <216245.rc2687157702@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2687157702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +      magick -background none "$out/share/howdy-gtk/logo.png" -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/howdy.png
> +    done
> +
> +    chmod +x $out/lib/howdy-gtk/init.py
> +  '';
> +
> +  pythonEnv = python3.buildEnv.override {
> +    extraLibs = mapAttrsToList (n: v: v) (

Oh I see. This is a bit awkward. Use `lib.attrVals finalAttrs.finalPackage.passthru.pythonDeps python3.pkgs`
