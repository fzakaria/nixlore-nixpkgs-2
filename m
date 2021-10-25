From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [CA-drvs/repro] `perl5.34.0-libnet-3.12` is not reproducible
Date: Mon, 25 Oct 2021 13:04:49 +0000
Message-ID: <142773.c950907311@nixpkgs.nixlore.dev>
In-Reply-To: <142773@nixpkgs.nixlore.dev>
References: <142773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142773#issuecomment-950907311
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash key ordering issue raised in closed https://github.com/NixOS/nixpkgs/pull/141083, could be patched for this derivation with upstream fix https://github.com/steve-m-hay/perl-libnet/pull/44 from @trofi 

```
$ nix-build --keep-failed --check -A perlPackages.libnet
[...]
$ diffoscope /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12 /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check
--- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12
+++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check
│   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib
├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib
│ │   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib/perl5
│ ├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib/perl5
│ │ │   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib/perl5/site_perl
│ │ ├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib/perl5/site_perl
│ │ │ │   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib/perl5/site_perl/5.34.0
│ │ │ ├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib/perl5/site_perl/5.34.0
│ │ │ │ │   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib/perl5/site_perl/5.34.0/Net
│ │ │ │ ├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib/perl5/site_perl/5.34.0/Net
│ │ │ │ │ │   --- /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
│ │ │ │ │ ├── +++ /nix/store/y5hx4mk1y2m7pnvksalnxx6dq2y4x86f-perl5.34.0-libnet-3.12.check/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
│ │ │ │ │ │┄ Ordering differences only
│ │ │ │ │ │ @@ -1,14 +1,14 @@
│ │ │ │ │ │  {
│ │ │ │ │ │ -	'inet_domain' => undef,
│ │ │ │ │ │ +	'daytime_hosts' => [],
│ │ │ │ │ │  	'time_hosts' => [],
│ │ │ │ │ │ -	'pop3_hosts' => [],
│ │ │ │ │ │ -	'ph_hosts' => [],
│ │ │ │ │ │  	'test_hosts' => 1,
│ │ │ │ │ │ +	'test_exist' => 1,
│ │ │ │ │ │ +	'ftp_int_passive' => 1,
│ │ │ │ │ │ +	'ph_hosts' => [],
│ │ │ │ │ │ +	'smtp_hosts' => [],
│ │ │ │ │ │  	'ftp_testhost' => undef,
│ │ │ │ │ │ -	'daytime_hosts' => [],
│ │ │ │ │ │  	'nntp_hosts' => [],
│ │ │ │ │ │ -	'smtp_hosts' => [],
│ │ │ │ │ │ -	'ftp_int_passive' => 1,
│ │ │ │ │ │ +	'inet_domain' => undef,
│ │ │ │ │ │  	'snpp_hosts' => [],
│ │ │ │ │ │ -	'test_exist' => 1,
│ │ │ │ │ │ +	'pop3_hosts' => [],
│ │ │ │ │ │  }

```
