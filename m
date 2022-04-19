From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Tue, 19 Apr 2022 16:30:15 +0000
Message-ID: <168012.c1102854104@nixpkgs.nixlore.dev>
In-Reply-To: <168012@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#issuecomment-1102854104
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding discussion point 1, the closure sizes of `pulseaudio`:

after this PR:
/nix/store/2ddkmmd77g1nl12l60h2fpn0833ggd2w-pulseaudio-15.0      927.2M

before this PR (77e60d890f0bf13f76ef8938a09156f190018c76):
/nix/store/lk3gr6i7bdnwap99p2dyk58mm1y1kphs-pulseaudio-15.0      206.3M

This makes it pretty clear that pulling in gstreamer in systems not depending on it otherwise is a bad idea. I'll hide this new codec support behind a feature flag that is false by default, but true for `pulseaudioFull`.
