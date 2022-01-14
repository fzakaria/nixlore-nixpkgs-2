From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Rework activation script restarts
Date: Fri, 14 Jan 2022 18:10:18 +0000
Message-ID: <150859.rc785054036@nixpkgs.nixlore.dev>
In-Reply-To: <150859.patch.2cf157c781ef@nixpkgs.nixlore.dev>
References: <150859@nixpkgs.nixlore.dev> <150859.patch.2cf157c781ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150859#discussion_r785054036
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -395,21 +396,39 @@ sub filterUnits {
> [...]
> +        # Detect template instances.
> +        if (!-e $newUnitFile && $unit =~ /^(.*)@[^\.]*\.(.*)$/) {
> +          $baseUnit = "$1\@.$2";
> +          $newUnitFile = "$out/etc/systemd/system/$baseUnit";
> +        }
> +
> +        my $baseName = $baseUnit;
> +        $baseName =~ s/\.[a-z]*$//;

Maybe `File::Basename::basename` would be safer. (It's in core)
