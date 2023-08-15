From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 19:33:58 +0000
Message-ID: <247909.rc1295028905@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295028905
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, fontconfig
> +, libX11
> +, libXft
> +, libXcursor
> +, libXcomposite
> +, conf ? null
> +}:
> +stdenv.mkDerivation {

Can we switch to [the `finalAttrs` / "passing a function instead of recursive set" pattern](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes), so we can refer to the `version` in `src`?

```suggestion
}:

stdenv.mkDerivation (finalAttrs: {
```
