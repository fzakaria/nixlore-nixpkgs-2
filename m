From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Tue, 09 Jun 2020 15:59:08 +0000
Message-ID: <89310.c641399381@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-641399381
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! First of all sorry for the delay, I really intended to respond earlier. I'll try to respond to the statements made during the last week in a more or less chronological order.

> It's actually a strength of the new approach that you can just use plain text patches to fix issues :)

Can you elaborate this, please? Can't you patch e.g.  the `go.mod` of a repo for modifications? Or are you explicitly talking about sources within `vendor/`? (fair point then - didn't know that).

> However I really just want to get rid of buildGoPackages as much as possible, so I'm doing this to try and get #86282 merged.

We still have the issue with the fixed-output derivation here (but we discussed about this in the past IIRC and I acknowledge that we have different opinions - also, we should discuss this in the corresponding PR then).

> I'm confused - buildGoModule never supported deps.nix.

That's right: I'm talking about convenience: `buildGoModule` used to be (or is) something which takes care of pulling the proper dependencies which is why people occasionally prefer it over `buildGoPackage`.

I only observed the need to fix some packages manually in a post-fetch hook after your patch which reminded me of the `deps.nix` approach where you had to create your own build-structure to generate a `deps.nix`.

> That's the next complaint to fix, either by using deps.nix to generate the vendor folder, or by writing a go module proxy which can be configured via deps.nix.

I see. My posts weren't meant as complaint or something, I mainly want to understand the motivation and technical reasons :) 

> Most overrideModAttrs options are pretty small (and maybe I should go see if I can make them top line options).

That's true, but it still means that you have to dive into the dependency tree in some cases.

> I'm not seeing vendor.patch files?

Yeah, I removed the last one from `documize-community` a while ago. I thought I've seen it somewhere else as well, but I may be wrong. In that case, we can consider this discussion-point resolved I guess :) 

> also made some progress on getting vgo2nix to work nicely with buildGoModule: nlewo@09ac010#diff-5cc2ec5eab07fa4ee4e3ba57846f5134R53 This means we no longer have evil fixed-input derivations.

Oh that's nice!

---

Apart from that, thanks a lot for working so hard on this. As far as I understand this now, with some pending PRs getting merged, we have a fairly stable improvement for `buildGoModule` that only causes issues for packages with incompatible or problematic project-setups (i.e. approaches that are disregarded by the Go community?)
