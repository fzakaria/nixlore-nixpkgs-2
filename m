From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sun, 21 Aug 2022 17:43:13 +0000
Message-ID: <93327.c1221590917@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1221590917
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something of a +1, but expressed as a (re?)statement of a use-case, which I haven't seen, in black and white, in this issue or [its progenitor](https://github.com/NixOS/nixpkgs/issues/9682) (but which I may _very_ well have missed in the epic flow).  This is related to @jeff-hykin 's point in [a comment above](https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-825645691).

> Say I have a collection of nix-installed software that works for my project, now, and I want to be able to reproduce that in future _or tell someone else how to_.  How do I do that?  That ‘tell someone else’ could be me writing in a publication ‘download this published data from `<URL>`, then (install NixPkgs and) install tools A, B and C using `nix-shell my-magic-software-set.nix`, and you will see what I'm seeing and can reproduce my research’.  I want those instructions to be good for at least ten years.  How do I assemble the contents of `my-magic-software-set.nix`?

If I have a working suite of software versions just now (but I know the previous release had a bug and I'm worried the next one will have a regression), I can look at the `$PATH` to work out the hash of the derivation and then I can write that down somewhere, and later, if I'm understanding [Lazamar's site](https://lazamar.co.uk/nix-versions/) correctly, use that to retrieve that particular version, and all of the dependencies of _that specific version_.  I might end up rebuilding the world, but that's OK.  That's all a bit DIY, though – I'd hope that NixPkgs would make this a _lot_ easier, and that it was documented somewhere other than a github issue.

This process is what I personally thought was NixPkgs USP, and the fact that I couldn't find anything about it in the manual was puzzling me greatly until I tried searching the manual with google, and stumbled across the progenitor issue here.  To be clear: I long believed that the above scenario _was the point of NixPkgs_.

Note: despite the issue title, _this isn't a question about versions_, as such.  One may agree with commenters above, that ‘versions don't really mean anything’, or with the less extreme position that ‘at least they're useful as searchable metadata’.  I don't necessarily care what versions are in my magic-software-set, I just have to freeze them, for the sake of my own sanity and that of my article's readers.

The above assumes I get a hash by carefully storing it when I've got a working version (that's what notes/research-logs/record-keeping is for).  It would be nice to be able to search (including searching versions-as-metadata) for what was the current versions when ‘damn – I'm sure this was working six months ago – what version was Nix-current then?’  Lazamar's database can help here, but I find myself here, trying to work out how to unearth a package which isn't one that they cover.  And as others have said, one is surprised to have to rely on a third-party site for this.

Despite the length of this issue (and indeed of this comment), I'm still convinced that I'm missing something obvious, and that someone is about to say that this particular use-case is already trivially satisfied by X, Y and Z (where none of X, Y or Z are ‘clone the entire git repo’).  I'm sure that TFM is trying to tell me this, but it assumes I am more comfortable with the Nix language than I am (it's clearly a great language, and I'm sure it'll be fun to learn at some point, but that might be a project for another day).
