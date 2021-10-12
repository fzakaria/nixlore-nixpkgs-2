From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Tue, 12 Oct 2021 10:06:10 +0000
Message-ID: <140046.c940862311@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-940862311
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Hmm, after playing with it, I might understand the original rationale. The version check in `bootctl update` only skips copying if the installed one is newer. It seems to always update even if it's the same version. It's also rather noisy, though that could probably be suppressed.

Instead of comparing if the new version is greater, I think it would then be sufficient to just check if the version strings are different: If the new version is lower, `bootctl update` will do nothing (as before); if it is the newer, we'll install the new version.
