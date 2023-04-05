From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Wed, 05 Apr 2023 17:28:58 +0000
Message-ID: <208902.rc1158814480@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060844851@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060844851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1158814480
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -200,6 +206,11 @@ in
>    config = {
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
> +      if [[ -e /run/current-system ]]; then

Of course it _can_ be merged like this and it wouldn't break anything and still be useful. But it's still the wrong place, limiting its functionality and violating boundaries for a NixOS activation. We might get a issue down the line with a request for the diff to also work for `dry-activate`, which will go unnoticed for a couple years until somebody figures out that it should've been in `stc.pl` all along. Or we might get a lot of other PR's all adding custom system-differs to activation scripts, duplicating the problem all around instead of actually improving `stc.pl`.

So just by implementing a better solution today we may remove a lot of trouble in the future. I'd even say this is the core reason why Nixpkgs is such a mess today, because we rarely think about the right solution and instead just hack around everything. A bit of a digression though..

But in this case it's not that hard, you just need to find the right place in `stc.pl` and make Perl optionally run a command.
