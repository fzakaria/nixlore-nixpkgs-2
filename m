From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Sun, 27 Mar 2022 07:24:17 +0000
Message-ID: <161098.c1079865075@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1079865075
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome, it would prevent the rude surprise I got from `networking/browsers/brave`.

Shouldn't the `#sec-meta-sourceProvenance` have a fourth subheading describing `lib.sourceTypes.fromSource`, simply for completeness?

> the *absence* of that `sourceType` does not *guarantee* the absence of that category of `sourceType` in the package's contents.

Would it be possible to mention that while there is no guarantee, nixpkgs maintainers should add additional `sourceType`s promptly when it becomes known that these `sourceTypes` are contained in the package?  Just to make it clear that inaction in the face of this knowledge is not a matter that is up to the maintainer's individual discretion.  I know this sounds obvious, but I got some weird pushback on #148890 arguing that a BSD-licensed blob with no source code counts as "open source".

(This should have been brought up during the RFC discussion; it is too late now)
Lastly -- and it's probably way too late in the game to nitpick like this -- is there a reason why the field is called `sourceProvenance`?  When I see that my brain parses it as "this is the provenance of the source code" when in fact this field documents the provenance of the *binaries* that will be executed -- did these binaries originate from me or Hydra building, or did these binaries fall out of the sky and land with a squishy blob-sound on the sidewalk?  If a Alice writes two programs and distributes source for one and binaries for the other, the provenance of the *source code* for both programs is the same: "from Alice".  If these were packaged in nixpkgs, the provenance of the *binaries* for the two programs would be different: one of the binaries would originate from Alice, the other would originate from Hydra (or a local build).

Is there a reason why this field isn't `binaryProvenance` or just `provenance`?

Anyways, whatever it is called, I am very glad that this important property will now be machine-checked!
