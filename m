From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 28 Mar 2022 06:19:46 +0000
Message-ID: <161098.c1080245839@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1080245839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would help a lot if the documentation for `meta.sourceProvenance` started out by defining it with a sentence of the form "The value of a package's `meta.sourceProvenance` attribute specifies ....".  For example: "The value of a package's `meta.sourceProvenance` attribute specifies the provenance of the package's build outputs."

This should have been brought up during the RFC discussion; it is too late now
> Whereas people use the term "open source" with quite a flexible meaning of the word "source", which is what dragged me in the direction of that word.

It really isn't flexible at all.  Source code means "[the preferred form in which a programmer would modify the program](https://opensource.org/osd)."

> > Is there a reason why this field isn't `binaryProvenance` or just `provenance`?
>
> I think I don't want to bind it to the word "binary" either

And just plain "`provenance`"?

> Firstly perhaps this is more an indication that I drew the line between code and firmware in the wrong place using the definition of main CPU or peripheral processor.

No, you did exactly the right thing.  "Firmware" is a subjective term, just like "low-level software" and "systems software".  These are useful terms for casual discussion, but using them in policies is asking for trouble.  I hope you stick with the "Executes on CPU vs Executes on Peripheral" criteria.  Otherwise it just creates a loophole for CPU software that chooses to describe itself as "firmware" -- which seems to be happening exponentially more often nowadays.

I just realized that nixpkgs has expressions for the Intel and AMD microcode blobs, so my concerns with microcode really belong with the maintainers of those packages.  Please consider them resolved with respect to this PR.

> I'd actually fully expect users who care about transparency to already be barring anything non-open-source from their systems and for these packages' `sourceProvenance` to be considered irrelevant.

So, if I understand correctly, when a package's `license` is `unfree` or `unfreeRedistributable` or `unfreeRedistributableFirmware`, the meaning of `sourceProvenance` changes?  Specifically, in these cases, `sourceProvenance` has no meaning.  Have I understood correctly?  If these special cases exist then they should certainly be documented, along with the fact that `meta.license` affects the meaning of `sourceProvenance`.
