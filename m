From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Wed, 22 Jul 2020 20:03:09 +0000
Message-ID: <93629.rc459050116@nixpkgs.nixlore.dev>
In-Reply-To: <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459050116
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
> @@ -0,0 +1,78 @@
> [...]
> +let
> +  inherit (lib) types;
> +  cfg = config.services.croc;
> +in
> +{
> +  options.services.croc = {
> +    enable = lib.mkEnableOption "croc relay";
> +    ports = lib.mkOption {

Generally we put an `openFirewall` option in to make sure the user really wants to open ports... but that's the entire point you're running `croc` relay :thinking:

I'm trying to think if I have seen any services which are only network oriented like this and **don't** have an `openFirewall` option.
