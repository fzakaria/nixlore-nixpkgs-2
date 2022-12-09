From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix build
Date: Fri, 09 Dec 2022 15:08:36 +0000
Message-ID: <205193.c1344421032@nixpkgs.nixlore.dev>
In-Reply-To: <205193@nixpkgs.nixlore.dev>
References: <205193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205193#issuecomment-1344421032
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched the AppImage wrapping to run the app under strace, and it _does_ seem to actually hunt for libudev/libsystemd. I'm not sure what _for_, given that it works entirely fine without it, but it seems prudent to at least have it written down.
I do seem to be at least somewhat mistaken about how isolated AppImages are from the ambient environment, given that there is no glibc or dynamic linker present in the image. It might be worth going for the compromise of leaving an unpatched libsystemd in, in case some untested functionality in the app does rely on it, like firmware upgrades or initial device setup/discovery.
