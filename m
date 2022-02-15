From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: avoid Array::Compare dependency
Date: Tue, 15 Feb 2022 14:33:16 +0000
Message-ID: <160176.rc806894853@nixpkgs.nixlore.dev>
In-Reply-To: <160176.patch.3d713efe41eb@nixpkgs.nixlore.dev>
References: <160176@nixpkgs.nixlore.dev> <160176.patch.3d713efe41eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160176#discussion_r806894853
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -221,9 +220,13 @@ sub unrecord_unit {
> [...]
>  sub compare_units {
>      my ($old_unit, $new_unit) = @_;
> -    my $comp = Array::Compare->new;
>      my $ret = 0;
>  
> +    my $comp_array = sub {
> +      my ($a, $b) = @_;
> +      return join("\0", @$a) eq join("\0", @$b);

Incredible that I used a third-party library for this…

Little nit, perlcritic complains about `@$`: https://metacpan.org/pod/Perl::Critic::Policy::References::ProhibitDoubleSigils
