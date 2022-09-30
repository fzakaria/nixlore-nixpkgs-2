From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Fri, 30 Sep 2022 15:30:05 +0000
Message-ID: <193533.c1263720294@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1263720294
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also looks like the `buildNodejs` function patches xcode_emulation.py in `postPatch` and `postInstall` to deal with lack of Xcode, but not in a way that seems to work with any recent Node.js versions.

It looks like the patches you talk about are *ancient* (introduced in 822abc49adc7b130e3bdc99bdfaf2503a6cf699d), so that doesn't surprise me. We can definitely drop them in favor of version-specific patches, IMO.

> Also, I'm assuming a PR to patch Node.js to avoid the need for xcbuild would have to go to staging, since touching `nodejs` makes quite a few rebuilds (~1k on x86_64-linux alone) even if it is a low-risk change?

The high amount of rebuilds was caused by your nodePackages change, I presume. I think that's a candidate for staging then, yes. (@vcunat can confirm, though.)

> Edit: I also did not see any reason that patch was dropped for the v16 update in #120008

Yeah, I assume it was just forgotten about. 😔
