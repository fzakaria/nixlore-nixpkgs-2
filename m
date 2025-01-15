From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:12:58 +0000
Message-ID: <195231.rc1916832475@nixpkgs.nixlore.dev>
In-Reply-To: <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1916832475
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "vikunja-desktop-${version}";
> +  pname = finalAttrs.name;
> +  inherit version src;
> +
> +  sourceRoot = "${finalAttrs.src.name}/desktop";

We need the flag for pnpm install '--shamefully-hoist' since per default pnpm does not install its packages to `node_modules` see [this](https://github.com/electron-userland/electron-builder/issues/6289#issuecomment-1042620422). From my [understanding](https://pnpm.io/cli/install#--shamefully-hoist) it will symlink all packages to `node_modules`.
