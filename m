From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perlPackages.Testutf8` fails when cross-compiling
Date: Wed, 07 Jun 2023 19:28:05 +0000
Message-ID: <198548.c1581386906@nixpkgs.nixlore.dev>
In-Reply-To: <198548@nixpkgs.nixlore.dev>
References: <198548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198548#issuecomment-1581386906
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this issue as well and am coming to this trying to cross compile nixos to `armv7l` (so not a Perl expert at all), but I think I can see why it's happening:

 Looking at this issue, the problem seems to be that the default install target is `install_sax_pureperl`, which is defined in the package's `Makefile.PL` to be:
```
\t\@\$(PERL) -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
```
This won't work during cross-compilation because the PERL variable points to a perl.mini (not a full perl), which is only supposed to be used for configuration - according to the few references I've seen. 

The nix derivation also has a `postInstall` attribute that also uses the PERL variable - which will also be inappropriate during cross-compilation.

Not knowing the Perl ecosystem very well, I wonder if we could change the installTarget to `pure_install`, which would stop this stateful mutation. If it's actually needed (I don't know), then perhaps there is another way to configure the interpreter using a config file or something similar?
