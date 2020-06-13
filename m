From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Sat, 13 Jun 2020 08:01:25 +0000
Message-ID: <89445.c643588183@nixpkgs.nixlore.dev>
In-Reply-To: <89445@nixpkgs.nixlore.dev>
References: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445#issuecomment-643588183
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what is the reason? You're likely to have a version of ruby that includes gcc on your system anyway

Not If I'll apply #90151 and this overlay:

```nix
self: super:

{
  ruby = super.ruby.override {
    # rubyMinimal disables too much features required by asciidoctor
    rubygemsSupport = true;
    jitSupport = false;
    useRailsExpress = false;
    zlibSupport = true;
    opensslSupport = true;
    gdbmSupport = false;
    cursesSupport = false;
    docSupport = false;
    yamlSupport = false;
    fiddleSupport = false;
  };
}
```

This allows me to not need GCC  for `asciidoctor` for example - which is the only ruby gem I use. For example, run with this PR and that overlay applied:

```sh
$ nix why-depends -f. asciidoctor gcc
```

And you should get:

```
'asciidoctor' does not depend on 'gcc'
```

And without #90151, (and without the overlay because it would fail) you should get:

```
/nix/store/nyb3ry2yvhskrlni9dphfmj3w1ylakaw-asciidoctor-2.0.10
╚═══bin/asciidoctor -> /nix/store/06rmj52zhnb7kkp3dzvicaiddj9a8zmx-asciidoctor-2.0.10/bin/asciidoctor
    => /nix/store/06rmj52zhnb7kkp3dzvicaiddj9a8zmx-asciidoctor-2.0.10
    ╚═══bin/.asciidoctor-epub3-wrapped: …#!/nix/store/ighz4wp6bmpsm8x1lrsvwjz4m81r6a6d-ruby-2.6.6/bin/ruby.#.# This fi…
        => /nix/store/ighz4wp6bmpsm8x1lrsvwjz4m81r6a6d-ruby-2.6.6
        ╚═══lib/ruby/2.6.0/x86_64-linux/rbconfig.rb: …CONFIG["MJIT_CC"] = "/nix/store/r4l53b461b2lyclxn1pdj0n4hvbxl2l6-gcc-wrapper-9.3.0/bin/gcc".  CO…
            => /nix/store/r4l53b461b2lyclxn1pdj0n4hvbxl2l6-gcc-wrapper-9.3.0
```

`asciidoctor` is the only derivation that needs ruby that I actually use. I've updated the 1st comment in #90151 to exemplify this overlay as a possible usecase.

> We have no users in nixpkgs of rubyMinimal presumably because it's rather pointless.

Well I tend to agree - even for asciidoctor which should be pretty much a pure ruby gem, it still required `zlibSupport` and `opensslSupport` which aren't enabled in current `rubyMinimal`. Hence I tend to agree.

> And while of course we can strip gcc from rubyMinimal (there's no harm), I'd rather say drop rubyMinimal instead.

OK so I've updated #90151 to include a drop to `rubyMinimal`, including release notes and an alias. Waiting for your review :crossed_fingers: .
