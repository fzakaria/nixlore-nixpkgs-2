From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplosi: init at 0.1.1
Date: Fri, 13 Oct 2023 13:11:43 +0000
Message-ID: <259947.rc1358248167@nixpkgs.nixlore.dev>
In-Reply-To: <259947.rc1357548640@nixpkgs.nixlore.dev>
References: <259947@nixpkgs.nixlore.dev> <259947.rc1357548640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259947#discussion_r1358248167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplosi/package.nix b/pkgs/by-name/up/uplosi/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildGo121Module
> +}:
> +let
> +  version = "0.1.1";
> +  pname = "uplosi";
> +in
> +buildGo121Module {
> +  inherit pname version;

I'd argue that `overrideAttrs` is unlikely to work in both cases. However, if one day `buildGoModule (finalAttrs: { })` is implemented, it'll be simpler to rewrite from `buildGoModule rec { }`.
