From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Mon, 03 Apr 2023 16:31:31 +0000
Message-ID: <224489.rc1156194400@nixpkgs.nixlore.dev>
In-Reply-To: <224489.rc1156191393@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.rc1156191393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1156194400
X-GitHub-Login: cole-h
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
> +    // { default = true; };

Well, the idea is that the bootspec is always available so tools can rely on it any time after this PR is merged.

Then, tools don't need to synthesize a bootspec for generations older than the first one that enabled tool A, but instead only for generations older than the first one that contains this PR.
