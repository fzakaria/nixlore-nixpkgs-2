From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Thu, 01 Sep 2022 19:50:37 +0000
Message-ID: <189318.rc961043839@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961041946@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961041946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961043839
X-GitHub-Login: pennae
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

it is since very recently (https://github.com/NixOS/nixpkgs/pull/188993/commits/9bb82c35b750b5ffdebb906b696b135ef028b4f6), `mdDoc` arguments are unpacked and rewrapped with additional text.

this is also only temporary, we plan to remove `mdDoc` again for 23.05. it'll only be around during 22.11 for compatibility with existing systems.
