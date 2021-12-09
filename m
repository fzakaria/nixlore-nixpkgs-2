From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Add a massive test and do a slight refactor
Date: Thu, 09 Dec 2021 12:18:29 +0000
Message-ID: <149837.rc765734896@nixpkgs.nixlore.dev>
In-Reply-To: <149837.patch.68076287918c@nixpkgs.nixlore.dev>
References: <149837@nixpkgs.nixlore.dev> <149837.patch.68076287918c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149837#discussion_r765734896
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -146,6 +146,74 @@ sub fingerprintUnit {
> [...]
> +        # properties (resource limits and inotify watches)
> +        # seem to get applied on daemon-reload.
> +    } elsif ($unit =~ /\.mount$/) {
> +        # Reload the changed mount unit to force a remount.
> +        $unitsToReload->{$unit} = 1;
> +        recordUnit($reloadListFile, $unit);
> +    } elsif ($unit =~ /\.socket$/) {
> +        # FIXME: do something?

Maybe add a comment here on why we're not doing anything currently
