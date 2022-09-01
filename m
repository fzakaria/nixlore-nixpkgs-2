From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Thu, 01 Sep 2022 19:47:53 +0000
Message-ID: <189318.rc961041946@nixpkgs.nixlore.dev>
In-Reply-To: <189318.patch.aaea287e7870@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.patch.aaea287e7870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961041946
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -7,7 +7,7 @@ let
>    format = pkgs.formats.toml { };
>  in {
>    options.programs.rust-motd = {
> -    enable = mkEnableOption "rust-motd";
> +    enable = mkEnableOption (lib.mdDoc "rust-motd");

Not sure about this (and future `mkEnableOption` calls): Is this correct?
Because looking at the implementation of `mkEnableOption`, it seems like that would try to embed an attrset into a string.
