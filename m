From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/switch-to-configuration: Improve socket and timer handling, clean up, minor fixes, add test
Date: Thu, 14 Oct 2021 20:06:20 +0000
Message-ID: <141192.rc729303309@nixpkgs.nixlore.dev>
In-Reply-To: <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
References: <141192@nixpkgs.nixlore.dev> <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141192#discussion_r729303309
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -460,14 +537,28 @@ sub filterUnits {
> [...]
> +    my @unitsWithErrorHandling = grep { $_ !~ /\.socket$/ } sort(keys %unitsToRestart);
> +    my @unitsWithoutErrorHandling = grep { $_ =~ /\.socket$/ } sort(keys %unitsToRestart);
> +
> +    if (scalar(@unitsWithErrorHandling) > 0) {
> +        system("@systemd@/bin/systemctl", "restart", "--", @unitsWithErrorHandling) == 0 or $res = 4;
> +    }
> +    if (scalar(@unitsWithoutErrorHandling) > 0) {
> +        system("@systemd@/bin/systemctl", "restart", "--", @unitsWithoutErrorHandling);

stderr should be redirected to /dev/null here.
