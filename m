From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockertools: Update doc to use CommonMark
Date: Mon, 18 Jan 2021 17:06:09 +0000
Message-ID: <108914.c762373252@nixpkgs.nixlore.dev>
In-Reply-To: <108914@nixpkgs.nixlore.dev>
References: <108914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108914#issuecomment-762373252
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like the anchors are missing. I don't know what's the right way to create the anchors for the examples, but perhaps we can insert docbook syntax for it, similar to [HTML](https://stackoverflow.com/a/7335259/428586).
>
> I couldn't find anything about the `{anchor}` syntax suggested for headers [here](https://github.com/NixOS/nixpkgs/issues/105243) in the [spec](https://spec.commonmark.org/0.29) either.
>
> @ryantm what's the best way to create anchors for examples?
>
> > ```
> > ...
> > warning: failed to load external entity "functions/library/generated/overrides/lib.options.showOption.xml"
> > jing doc-support/result/docbook.rng manual-full.xml
> > /build/doc/manual-full.xml:13148:59: error: IDREF "ex-dockerTools-buildImage-runAsRoot" without matching ID
> > /build/doc/manual-full.xml:12728:49: error: IDREF "ex-dockerTools-buildImage" without matching ID
> > make: *** [Makefile:29: validate] Error 1
> > builder for '/nix/store/yajds5xax6hjdjdqm4y23xvkvhpbr36r-nixpkgs-manual.drv' failed with exit code 2
> > error: build of '/nix/store/yajds5xax6hjdjdqm4y23xvkvhpbr36r-nixpkgs-manual.drv' failed
> > ```
> >
> >
> > For this I tried `(see <xref linkend="ex-dockerTools-buildImage"/>)` per #105243 but build fails with same error.
> > Any help is appreciated.

> @roberth We are using Pandoc's Bracketed Spans extension. It seems like it has decent popular support on the CommonMark forums: https://talk.commonmark.org.
>
> You can add an anchor anywhere with `[]{#anchor-id}`, which we are doing in the GNOME section currently.

Will try, this is the same case for ocitools and snaptools.
