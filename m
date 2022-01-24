From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:10:42 +0000
Message-ID: <156503.rc790779606@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790744334@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790744334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790779606
X-GitHub-Login: roberth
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

I've added a comment:
```
        # "; true" => make the `$out` argument from switch-to-configuration.pl
        #             go to `true` instead of `echo`, hiding the useless path
        #             from the log.
        default = "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
```
