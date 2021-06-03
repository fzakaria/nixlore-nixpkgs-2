From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Thu, 03 Jun 2021 12:38:46 +0000
Message-ID: <125380.c853836315@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853836315
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the iso from hydra has `Modified` timestamps at `1980-01-01 00:00:00 +0000`, while my locally built iso has them at `1970-01-01 00:00:01 +0000`.

You would expect 1970, i.e. as per the last bullet of https://nixos.org/manual/nix/stable/index.html#ssec-derivation). When I look at the filesystem on the machine I built my iso, the timestamp is also `1970-01-01 01:00:01 +0000`, just like on my regular machine (where I strongly suspect it came from the hydra cache).

So the question now is: where did hydra get that 1980 date from for these 3 paths? (it indeed seems unlikely that this was introduced by mksquashfs)
