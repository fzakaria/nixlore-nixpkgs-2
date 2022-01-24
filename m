From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:11:45 +0000
Message-ID: <156503.rc790780587@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790744334@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790744334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790780587
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -224,6 +214,36 @@ in
>        '';
>      };
>  
> +    system.build = lib.tmpFixupSubmoduleBoundary {
> +      installBootLoader = mkOption {
> +        internal = true;
> +        default = "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";

Ah, thanks, didn't realise it was called with `$out`
