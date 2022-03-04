From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Fri, 04 Mar 2022 10:32:46 +0000
Message-ID: <156510.c1059039638@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1059039638
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisect says 71f1f4884b5e40ae6647fa7f0f1890554ad6aa7d `openssl: stop static binaries referencing libs` broke `perlPackages.NetSMTPSSL` tests in `staging`:

```
$ nix build -f. perlPackages.NetSMTPSSL -L
...
perl5.34.0-Net-SMTP-SSL> check flags: SHELL=/nix/store/wxpwn8vqrxvhbcx7y789kbj3y71pany1-bash-5.1-p16/bin/bash VERBOSE=y test
perl5.34.0-Net-SMTP-SSL> PERL_DL_NONLAZY=1 "/nix/store/sfdzwbpj57pyqmdx2xyq5a0zdllvb326-perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
perl5.34.0-Net-SMTP-SSL> t/test.t .. Can't load '/nix/store/g8bjrvnc4phg78c7j8kj4wpfsz56s90f-perl5.34.0-Net-SSLeay-1.92/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/auto/Net/SSLeay/SSLeay.so' for module Net::SSLeay: /nix/store/g8bjrvnc4phg78c7j8kj4wpfsz56s90f-perl5.34.0-Net-SSLeay-1.92/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/auto/Net/SSLeay/SSLeay.so: undefined symbol: GENERAL_NAME_free at /nix/store/sfdzwbpj57pyqmdx2xyq5a0zdllvb326-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/DynaLoader.pm line 193.
perl5.34.0-Net-SMTP-SSL>  at /nix/store/i1svzz642zrcsi2k8jqmyn3aaiv08f1b-perl5.34.0-IO-Socket-SSL-2.068/lib/perl5/site_perl/5.34.0/IO/Socket/SSL.pm line 19.
perl5.34.0-Net-SMTP-SSL> Compilation failed in require at /nix/store/i1svzz642zrcsi2k8jqmyn3aaiv08f1b-perl5.34.0-IO-Socket-SSL-2.068/lib/perl5/site_perl/5.34.0/IO/Socket/SSL.pm line 19.
perl5.34.0-Net-SMTP-SSL> BEGIN failed--compilation aborted at /nix/store/i1svzz642zrcsi2k8jqmyn3aaiv08f1b-perl5.34.0-IO-Socket-SSL-2.068/lib/perl5/site_perl/5.34.0/IO/Socket/SSL.pm line 19.
perl5.34.0-Net-SMTP-SSL> Compilation failed in require at /build/Net-SMTP-SSL-1.04/blib/lib/Net/SMTP/SSL.pm line 6.
perl5.34.0-Net-SMTP-SSL> BEGIN failed--compilation aborted at /build/Net-SMTP-SSL-1.04/blib/lib/Net/SMTP/SSL.pm line 6.
perl5.34.0-Net-SMTP-SSL> Compilation failed in require at t/test.t line 2.
perl5.34.0-Net-SMTP-SSL> # Looks like your test exited with 2 before it could output anything.
perl5.34.0-Net-SMTP-SSL> t/test.t .. Dubious, test returned 2 (wstat 512, 0x200)
perl5.34.0-Net-SMTP-SSL> Failed 1/1 subtests
perl5.34.0-Net-SMTP-SSL> Test Summary Report
perl5.34.0-Net-SMTP-SSL> -------------------
perl5.34.0-Net-SMTP-SSL> t/test.t (Wstat: 512 Tests: 0 Failed: 0)
perl5.34.0-Net-SMTP-SSL>   Non-zero exit status: 2
perl5.34.0-Net-SMTP-SSL>   Parse errors: Bad plan.  You planned 1 tests but ran 0.
perl5.34.0-Net-SMTP-SSL> Files=1, Tests=0,  0 wallclock secs ( 0.01 usr  0.00 sys +  0.03 cusr  0.00 csys =  0.04 CPU)
perl5.34.0-Net-SMTP-SSL> Result: FAIL
perl5.34.0-Net-SMTP-SSL> Failed 1/1 test programs. 0/0 subtests failed.
perl5.34.0-Net-SMTP-SSL> make: *** [Makefile:851: test_dynamic] Error 2
```
