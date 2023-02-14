From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: Chromium headless-shell at stable (110.0.5481.77)
Date: Tue, 14 Feb 2023 01:23:07 +0000
Message-ID: <216085.c1428962883@nixpkgs.nixlore.dev>
In-Reply-To: <216085@nixpkgs.nixlore.dev>
References: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085#issuecomment-1428962883
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not keen on maintaining another Chromium package so chromiumHeadlessShell would need a dedicated maintainer (probably you). The maintainer would have to test major version bumps in advance (so that we don't delay security updates) and fix potential issues.

Sure, I'm happy to maintain it. I just added myself to the maintainers. In my experience of cherry-picking this onto different Nixpkgs versions, the `headless_shell` flags are a bit more stable than the general Chromium flags. I'd also be happy to add some smoke tests in the form of a Chrome Devtools Protocol test harness.

> Nix isn't "efficient" in terms of storage space

Well, the great thing about this variant is that it's so slimmed down. The actual built headless-shell is only `259MB`, and the rest of the dependencies in the closure are shared with normal Chromium. Surely that amount of extra space is more palatable than the other Chromium variants.

> I'm not sure if there's enough demand for this package to justify adding it to Nixpkgs

IMO headless shell is an awesome variant and there would be more usage if it were easier to get one's hands on. All of the major Chrome automation and CI tools I've seen mention it. The problem is that it's hard to get a built version for your distro and even harder to build from scratch (which is why [docker-headless-shell](https://github.com/chromedp/docker-headless-shell) is so popular). I think Nixpkgs could take the lead here and help shrink everyone's browser CI images by hundreds of megabytes.

Pretty please? :)

EDIT: also happy to engage with the community of course! Not quite sure how to go about doing that, should I perhaps make a Discourse post?
