From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] perlPackages.NetCIDRLite: add patch to prevent leading zeroes in ipv4 octets
Date: Tue, 30 Mar 2021 22:37:26 +0000
Message-ID: <118099.rc604476016@nixpkgs.nixlore.dev>
In-Reply-To: <118099.patch.353daf408154@nixpkgs.nixlore.dev>
References: <118099@nixpkgs.nixlore.dev> <118099.patch.353daf408154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118099#discussion_r604476016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch b/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch
> @@ -0,0 +1,53 @@
> [...]
> ++ok($@=~/Can't determine ip format/);
> ++
> ++my $err_octal = Net::CIDR::Lite->new;
> ++eval { $err_octal->add("010.0.0.0/8") };
> ++ok($@=~/Can't determine ip format/);
> ++
> ++eval { $err_octal->add("10.01.0.0/8") };
> ++ok($@=~/Can't determine ip format/);

When are these tests executed? I tried to add some more tests to confirm a hypothesis and the number of tests doesn't change at all.

```patch
diff --git a/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch b/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch
index 337111b6c04..36cf253af40 100644
--- a/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch
+++ b/pkgs/development/perl-modules/Net-CIDR-Lite-prevent-leading-zeroes-ipv4.patch
@@ -51,3 +51,6 @@ index cf32c5e..292456d 100644
 +
 +eval { $err_octal->add("10.01.0.0/8") };
 +ok($@=~/Can't determine ip format/);
++
++eval { $err_octal->add("0100.0.0.0/8") };
++ok($@=~/Can't determine ip format/);
```
