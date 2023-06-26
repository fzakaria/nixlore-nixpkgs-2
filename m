From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 21:52:37 +0000
Message-ID: <225513.c1608359898@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1608359898
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just respond to a couple points -- I still need to investigate the `gqskt` dynamic library issue.

> I advertised on all channels.

Well, you have a closed PR on the [longstanding Nixpkgs issue](https://github.com/NixOS/nixpkgs/issues/20649) which I would have seen but no comment about the followup. Anyway, glad to study it now!

> it's just a format difference

In my mind being checked into Nixpkgs vs. fetched from outside is the key difference. Consider the historical decision to include all Hackage metadata (from Haskell) directly in Nixpkgs. The file `pkgs/development/haskell-modules/hackage-packages.nix` is currently 12MB in size. Every user of Nixpkgs pays the price for this when cloning the repo, even if they aren't using any Haskell packages. It seems to me that continuing this approach for other languages is unsustainable. Julia's General registry contains on the order of 10,000 packages, just like Hackage, so any attempt to include a subset of it in Nixpkgs is likely to grow over time into a huge file.

> you essentially block users picking up new versions and libraries until the nix community updates it

Not at all! Per a feature request higher in this thread, users can `override` with a more recent version of the registry. The registry we use is auto-updated daily [here](https://github.com/codedownio/General/actions), so you can easily get the bleeding-edge stuff.
