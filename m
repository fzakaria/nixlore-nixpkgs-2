From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Mon, 07 Mar 2022 21:46:50 +0000
Message-ID: <163069.rc821130185@nixpkgs.nixlore.dev>
In-Reply-To: <163069.rc820601349@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev> <163069.rc820601349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#discussion_r821130185
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -226,10 +239,20 @@ sub unrecord_unit {
> [...]
> +        AllowIsolate CollectMode
> +        SourcePath
> +    );
>  
>      my $comp_array = sub {
>        my ($a, $b) = @_;
> -      return join("\0", @{$a}) eq join("\0", @{$b});
> +      return join("\0", @{$a}) eq join "\0", @{$b};

Imho; the `perlcritic` suggestion doesn't make sense in this case, as dropping the parens for the last join() call makes it inconsistent with the first, and makes them appear different.
