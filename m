From: "ramgng" <ramgng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perlPackages.Testutf8` fails when cross-compiling
Date: Thu, 23 Mar 2023 13:36:43 +0000
Message-ID: <198548.c1481208988@nixpkgs.nixlore.dev>
In-Reply-To: <198548@nixpkgs.nixlore.dev>
References: <198548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198548#issuecomment-1481208988
X-GitHub-Login: ramgng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue persists in command
`$> nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.perlPackages.Testutf8`

Did similar changes for Testutf8 too but another Perl package failed:
```
error: builder for '/nix/store/mp6ap29xawb3mwjsb66dmy5z9a358g9a-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu.drv' failed with exit code 2;
       last 10 log lines:
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX::ParserFactory.3
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl::Reader.3
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX.3
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX::DocumentLocator.3
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX::PurePerl.3
       > Installing /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/share/man/man3/XML::SAX::Intro.3
       > Appending installation info to /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/lib/perl5/5.36.0/riscv64-linux/perllocal.pod
       > Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC contains: /nix/store/44xnllrmif2398vhfwk7nskafhv88sss-perl-riscv64-unknown-linux-gnu-5.36.0-mini/lib/perl5/cross_perl/5.36.0 /nix/store/0dka6kdnwpsk7rjywkfyvw3dgihw9ip5-perl-riscv64-unknown-linux-gnu-5.36.0/lib/perl5/5.36.0 /nix/store/0dka6kdnwpsk7rjywkfyvw3dgihw9ip5-perl-riscv64-unknown-linux-gnu-5.36.0/lib/perl5/5.36.0/riscv64-linux /nix/store/0dka6kdnwpsk7rjywkfyvw3dgihw9ip5-perl-riscv64-unknown-linux-gnu-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/0dka6kdnwpsk7rjywkfyvw3dgihw9ip5-perl-riscv64-unknown-linux-gnu-5.36.0/lib/perl5/site_perl/5.36.0/riscv64-linux /nix/store/am6q1w1cgk0nax02i4p62ddwgh396l6p-perl5.36.0-XML-NamespaceSupport-1.12-riscv64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0 /nix/store/am6q1w1cgk0nax02i4p62ddwgh396l6p-perl5.36.0-XML-NamespaceSupport-1.12-riscv64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/riscv64-linux /nix/store/5v2lvxgp5cjhibdczhgvf8lwvcc4nxrm-perl5.36.0-XML-SAX-Base-1.09-riscv64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0 /nix/store/5v2lvxgp5cjhibdczhgvf8lwvcc4nxrm-perl5.36.0-XML-SAX-Base-1.09-riscv64-unknown-linux-gnu/lib/perl5/site_perl/5.36.0/riscv64-linux /nix/store/7fhvq7m7r20lxi6i9smvj8z3v88vrpi3-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu/lib/perl5/site_perl .).
       > BEGIN failed--compilation aborted.
       > make: *** [Makefile:743: install_sax_pureperl] Error 2
       For full logs, run 'nix log /nix/store/mp6ap29xawb3mwjsb66dmy5z9a358g9a-perl5.36.0-XML-SAX-1.02-riscv64-unknown-linux-gnu.drv'.
error: 1 dependencies of derivation '/nix/store/fkp36ghyc5bc30ssyibj5ad8cxgzzy4r-perl-riscv64-unknown-linux-gnu-5.36.0-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9d1slcn6318p8jkk3hckias0mqfjvhzd-install-grub.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mgl01qiwv01rxxwc0fx215a2kzixrg5s-nixos-system-ghaf-host-22.11.20230323.467f913.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4mxfbydrjp4rffhn24xi6ddrrnsw259i-nixos-disk-image.drv' failed to build
[ghaf]$>
```
