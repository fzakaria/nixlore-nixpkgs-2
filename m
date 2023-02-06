From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmware: Fix bintools 2.39 regression (LOAD segment with RWX)
Date: Mon, 06 Feb 2023 00:18:57 +0000
Message-ID: <195275.c1418312992@nixpkgs.nixlore.dev>
In-Reply-To: <195275@nixpkgs.nixlore.dev>
References: <195275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195275#issuecomment-1418312992
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Didn't notice your edit.

Yes, I am doing some unholy mixing of nixpkgs versions (I am looking into update behavior, and pinned some nixpkgs 22.05 versions for that). I was using your fix against both `22.05` and `22.11`. The latter requires it, the former requires it not to be present.

Maybe I should have been a bit clearer with the intention of my post above:
1) Thank you for documenting the solution with the issue that it solves.
2) It should be `--no-warn-rwx-segments`. While the flag with just a single leading `-` works, that is not documented anywhere, not the standard form for long CLI flags, and may thus stop working in the future. (I originally thought the version with a single `-` was only accepted by older versions of `ld`, but that was wrong.)
