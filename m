From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.2.2
Date: Mon, 30 Aug 2021 17:08:27 +0000
Message-ID: <136199.rc698659022@nixpkgs.nixlore.dev>
In-Reply-To: <136199.patch.7f8a141a94bc@nixpkgs.nixlore.dev>
References: <136199@nixpkgs.nixlore.dev> <136199.patch.7f8a141a94bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136199#discussion_r698659022
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oauth2l/default.nix b/pkgs/tools/security/oauth2l/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoPackage, fetchFromGitHub, ... }:
> +
> +let version = "1.2.2"; in
> +
> +buildGoPackage {

Oh I'm sorry, I missed this. Can you change to `buildGoModule`? The nixpkgs documentation says `buildGoPackage` is the legacy way:
https://nixos.org/manual/nixpkgs/stable/#sec-language-go
