From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Sun, 27 Mar 2022 19:40:07 +0000
Message-ID: <161098.c1080005309@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1080005309
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to mention that while there is no guarantee, nixpkgs maintainers should add additional `sourceType`s promptly when it becomes known that these `sourceTypes` are contained in the package? Just to make it clear that inaction in the face of this knowledge is not a matter that is up to the maintainer's individual discretion. I know this sounds obvious, but I got some weird pushback on #148890 arguing that a BSD-licensed blob with no source code counts as "open source".

Perhaps - I think the key thing here is that we're starting from a position of having zero packages with their `sourceProvenance` set, and so, at least to start with, people can't really use the information as a guarantee of anything. And suddenly dropping a new mandatory requirement on maintainers heads overnight :shrug: dunno if I like being that guy. I'd rather a "softly softly" introduction.

Note from the RFC that at some point I'd like to add a flag that implies that the `sourceProvenance` for a package is comprehensive, and you _would_ be able to guarantee such a package has no other source types.

> Is there a reason why this field isn't `binaryProvenance` or just `provenance`?

I think I don't want to bind it to the word "binary" either - in fact I'm on the fence calling bytecode `binaryBytecode` as it arguably isn't a binary... if we expand this further to things like fonts and icons, that becomes harder to call "binary". Whereas people use the term "open source" with quite a flexible meaning of the word "source", which is what dragged me in the direction of that word.

> ... microcode ...

Firstly perhaps this is more an indication that I drew the line between code and firmware in the wrong place using the definition of main CPU or peripheral processor. Suggestions for better wording that would classify microcode as firmware welcome.

More to the point though, these microcodes are not open source and I'd actually fully expect users who care about transparency to already be barring anything non-open-source from their systems and for these packages' `sourceProvenance` to be considered irrelevant. I wasn't personally going to go round tagging everything proprietary with a binary `sourceProvenance`. Perhaps should set them to "Well duh".

But I'm sure someone's now going to point me to a package that is `unfree` but compiled from source :sob:
