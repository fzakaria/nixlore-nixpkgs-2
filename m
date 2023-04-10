From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Mon, 10 Apr 2023 08:32:30 +0000
Message-ID: <224489.rc1161542886@nixpkgs.nixlore.dev>
In-Reply-To: <224489.rc1157316824@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.rc1157316824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1161542886
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -79,9 +75,18 @@ let
>  in
>  {
>    options.boot.bootspec = {
> -    enable = lib.mkEnableOption (lib.mdDoc "Enable generation of RFC-0125 bootspec in $system/bootspec, e.g. /run/current-system/bootspec");
> +    enable = lib.mkEnableOption (lib.mdDoc "the generation of RFC-0125 bootspec in $system/boot.json, e.g. /run/current-system/boot.json")
> +      // { default = true; };
> +    enableValidation = lib.mkEnableOption (
> +      lib.mdDoc ''the validation of bootspec documents for each build.

It's highly unlikely because of those tests that we accept anything broken in nixpkgs, but for people relying on out of tree modules doing complicated stuff, this might offer an interesting amount of guarantees. I feel like this is a strike between cost and guarantees that is acceptable for nixpkgs.
