From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Fri, 11 Mar 2022 12:55:09 +0000
Message-ID: <163069.rc824688347@nixpkgs.nixlore.dev>
In-Reply-To: <163069.patch.461c1c9e86cc@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev> <163069.patch.461c1c9e86cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#discussion_r824688347
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -104,14 +106,27 @@ sub getActiveUnits {
> [...]
> +    my ($unit_name) = @_;
> +
> +    my $mgr = Net::DBus->system->get_service('org.freedesktop.systemd1')->get_object('/org/freedesktop/systemd1');
> +    my $units = $mgr->ListUnitsByNames([$unit_name]);
> +    if (scalar(@{$units}) == 0) {
> +        return 0;
> +    }
> +    my $active_state = @{@{$units}[0]}[3]; ## no critic (ValuesAndExpressions::ProhibitMagicNumbers)

This could probably be written in a simpler way:

```suggestion
    my $active_state = $units->[0]->[3]; 
```
