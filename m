From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] perlPackages.NetCIDRLite: add patch to prevent leading zeroes in ipv4 octets
Date: Tue, 30 Mar 2021 22:36:56 +0000
Message-ID: <118099.rc604475825@nixpkgs.nixlore.dev>
In-Reply-To: <118099.patch.353daf408154@nixpkgs.nixlore.dev>
References: <118099@nixpkgs.nixlore.dev> <118099.patch.353daf408154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118099#discussion_r604475825
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch b/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch
> @@ -0,0 +1,53 @@
> [...]
> +--- a/Lite.pm
> ++++ b/Lite.pm
> +@@ -181,7 +181,7 @@ sub _pack_ipv4 {
> +     my @nums = split /\./, shift(), -1;
> +     return unless @nums == 4;
> +     for (@nums) {
> +-        return unless /^\d{1,3}$/ and $_ <= 255;
> ++        return unless /^\d{1,3}$/ and !/^0\d{1,2}$/ and $_ <= 255;

how would this work for `0100.0.0.1`? Denied by `\d{1,3}`, silly me.
