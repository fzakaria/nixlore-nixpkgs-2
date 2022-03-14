From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Mon, 14 Mar 2022 13:13:28 +0000
Message-ID: <164034.rc825932239@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r825932239
X-GitHub-Login: ncfavier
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

Not a fan of the `/msx` everywhere, especially on clearly single-line strings. Why is that required?
