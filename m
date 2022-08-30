From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 30 Aug 2022 11:08:36 +0000
Message-ID: <180469.rc958340485@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r958340485
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,81 @@
> +{ lib, fetchFromGitHub, buildGoModule, installShellFiles, fetchurl }:
> +
> +let
> +  version = "4.36.5";
> +  webUiStatic = fetchurl {

I would move `webUiStatic` in the derivation so that end users can override it using `finalAttrs` and maybe put it as a `passthru` derivation too.
