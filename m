From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Sun, 09 Oct 2022 11:33:40 +0000
Message-ID: <194207.c1272522056@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1272522056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, your suggestion is to just use `raw` to have some **basic** merging capabilities

Yes. We can use `raw` where our knowledge of the options ends. When we don't know for what option an attribute in `config` is, we fall back to `raw`. This allows multiple definitions of `config` to each contribute their own "top level" `config.<name>` attributes, as long as the _intersection_ of those attributes has options declared for them.

> > We should have a type for overlays

I guess technically `packageOverrides` isn't an overlay because it lacks the `super` parameter, but otherwise they're the same.

> Overlays are IIRC not passed into config, but directly to <nixpkgs>.

Correct. The type for `nixpkgs.overlays` should be improved though.
