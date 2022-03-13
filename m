From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Sun, 13 Mar 2022 20:38:43 +0000
Message-ID: <164034.rc825500923@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r825500923
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -580,31 +586,31 @@ sub path_to_unit_name {
> [...]
>  # unit checking code above.
> -my ($prevFss, $prevSwaps) = parse_fstab("/etc/fstab");
> -my ($newFss, $newSwaps) = parse_fstab("$out/etc/fstab");
> -foreach my $mountPoint (keys(%$prevFss)) {
> -    my $prev = $prevFss->{$mountPoint};
> -    my $new = $newFss->{$mountPoint};
> -    my $unit = path_to_unit_name($mountPoint);
> +my ($cur_fss, $prev_swaps) = parse_fstab("/etc/fstab");

why rename `prevFss` to `cur_fss` but `prevSwaps` to `prev_swaps`?
