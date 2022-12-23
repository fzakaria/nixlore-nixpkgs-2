From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 23 Dec 2022 00:43:30 +0000
Message-ID: <156752.rc1055956007@nixpkgs.nixlore.dev>
In-Reply-To: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r1055956007
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,18 @@ sub addProfile {
> [...]
> -        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
> +        my $nixos_version = readFile("$link/nixos-version");
> +        # Figure out the kernel version
> +        my $kernel_dir = dirname(Cwd::abs_path("$link/kernel"));
> +        my @module_dirs = glob("$kernel_dir/lib/modules/*");
> +        my $kernel_version = "unknown";
> +        if (scalar @module_dirs > 0) {
> +            $kernel_version = basename($module_dirs[0]);

We might want to add kernel_version as an additional flag, either opt-in or opt-out, to at least allow for past behavior.
While the regex seems to be working fine I'm wondering if it would be possible to do this from within Nix and what advantages would it bring? My gut feeling would be that moving this from runtime to gen time might be a finicky for very little effort though, so feel free to disregard, my main concern would be about future proofing, or at least make it obvious we depend on this so breakage doesn't happen without noticing. A test is probably a better idea actually!
