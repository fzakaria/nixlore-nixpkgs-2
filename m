From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Improve mount unit handling
Date: Mon, 21 Aug 2023 06:53:21 +0000
Message-ID: <250316.rc1299681497@nixpkgs.nixlore.dev>
In-Reply-To: <250316.rc1299361597@nixpkgs.nixlore.dev>
References: <250316@nixpkgs.nixlore.dev> <250316.rc1299361597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250316#discussion_r1299681497
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -440,10 +446,16 @@ sub handle_modified_unit { ## no critic(Subroutines::ProhibitManyArgs, Subroutin
> [...]
> -        $units_to_reload->{$unit} = 1;
> -        record_unit($reload_list_file, $unit);
> +        # Just restart the unit. We wouldn't have gotten into this subroutine
> +        # if only `Options` was changed, in which case the unit would be reloaded.
> +        # The only exception is / and /nix because it's very unlikely we can safely
> +        # unmount them.
> +        if ($unit eq "-.mount" or $unit eq "nix.mount") {
> +            $units_to_skip->{$unit} = 1;

Well yes but actually no ;) It's another part in the spghetti. This is `handle_modified_unit` which is only called when `compare_units` didn't return 2. My change in that subroutine causes it to return 2 which mean that `handle_modified_unit` isn't called in the reload case anymore
