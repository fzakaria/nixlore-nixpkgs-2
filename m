From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Tue, 30 Aug 2022 12:57:04 +0000
Message-ID: <93327.c1231630316@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1231630316
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks, @jeff-hykin – what I was missing was ‘nix-pinning’.  Googling for that, I found [‘Towards reproducibility: pinning Nixpkgs’](https://nixos.org/guides/towards-reproducibility-pinning-nixpkgs.html), which I think I possibly _should_ have been aware of already (is that list of guides new?).

With that, and with a bit of trial-and-error at <https://status.nixos.org>, I was able to find a channel which contained the specific tool version I needed.  That means that I also now understand what Lazamar's tool is doing (each Nix ‘channel’ is a git branch, and the tool identifies the first commit on each channel/branch which has the searched-for tool version – yes?); I was clearly confused about that before.

I completely agree with you on the list of challenges to actual reproducible software.  Pinning lets NixPkgs provide step one of a process, and I don't think NixPkgs need aim further up the ladder than that.  Even thinking of wrestling with Python package versioning within NixPkgs seems overambitious to me (venvs are _everyone's_ friend!).

As is often the case after one has been cordially pointed to the right page of the FM, I feel a little foolish at not having known the answer already.  I don't remember seeing the current contents of [learn](https://nixos.org/learn.html) before, with the list of guides prominently higher than the discussion of Nix pills: if that's always been there, then now I do feel a bit dim; if that's newish, then excellent work whoever reworked the page.

Final reflections:

  * This does match the use-case I described, and is just about as easy as it should be, once one knows that ‘pinning’ is the right term.
  * I _now_ see that this present issue is about something different: ‘I'm fine with the channel I'm on, but I want a different version of specific package X’.  The above discussion makes more sense now than it did.  It's always a little hard to work out, post-enlightenment, why one _was_ confused, but in case it's useful...
  * The notion of ‘channel’ is not, to me, as clear and obvious as the author of [the relevant section of the manual](https://nixos.org/manual/nix/stable/package-management/channels.html) thinks it is.  That text describes a channel as ‘a place that contains a set of Nix expressions and a manifest’ – that's a definition in terms of the implementing technology.  A definition that's more hand-waving, but possibly more accessible to the naive (eg, me) would be something like ‘a channel is a set of package versions which are expected to work together; the most prominent example of a channel is the set of packages in a “release” such as nixpkgs-21.09-darwin’.  Realising that would I believe have given me more traction with the NixPkgs docs at an earlier stage.

This issue is probably as much a documentation issue as a functionality one.  The challenge of writing documentation is always the challenge of trying to remember not understanding something.  I hope that recording here the nature of my ignorance, while that precious ignorance is fast-fading away, will help advance the issue a little bit.
