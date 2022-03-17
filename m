From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Thu, 17 Mar 2022 11:07:57 +0000
Message-ID: <164034.rc829003018@nixpkgs.nixlore.dev>
In-Reply-To: <164034.rc825932239@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.rc825932239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r829003018
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -385,21 +392,21 @@ sub compare_units {
> [...]
> -    } elsif ($unit =~ /\.mount$/) {
> +    } elsif ($unit =~ /\.mount$/msx) {
>          # Reload the changed mount unit to force a remount.
>          # FIXME: only reload when Options= changed, restart otherwise
>          $units_to_reload->{$unit} = 1;
>          record_unit($reload_list_file, $unit);
> -    } elsif ($unit =~ /\.socket$/) {
> +    } elsif ($unit =~ /\.socket$/msx) {

It's not required at all but recommended by perlcritic.
I can see why people would not want it and if you want I can get rid of it everywhere and just disable the critic check.
I personally like it for consistency reasons and it actually reminded me to make the `/etc/os-release` more precise ;)
