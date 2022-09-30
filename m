From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Fri, 30 Sep 2022 14:27:00 +0000
Message-ID: <193533.c1263648040@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1263648040
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt, I tested out my branch in the macOS runner in GitHub Actions and it does look like just forward-porting that patch will work to remove the need for xcbuild in these packages

It also looks like the `buildNodejs` function patches xcode_emulation.py in `postPatch` and `postInstall` to deal with lack of Xcode, but not in a way that seems to work with any recent Node.js versions. So I could instead update that to patch it in a somewhat interpreter agnostic way -- it could just be somewhat fragile and version-specific patches like the one for v14 may be better long-term

Also, I'm assuming a PR to patch Node.js to avoid the need for xcbuild would have to go to staging, since touching `nodejs` makes quite a few rebuilds (~1k on x86_64-linux alone) even if it is a low-risk change?

Edit: I also did not see any reason that patch was dropped for the v16 update in #120008
