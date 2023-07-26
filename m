From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcl: can't find tzdata
Date: Wed, 26 Jul 2023 14:25:53 +0000
Message-ID: <243831.c1651916142@nixpkgs.nixlore.dev>
In-Reply-To: <243831@nixpkgs.nixlore.dev>
References: <243831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243831#issuecomment-1651916142
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like symlinking `/etc/zoneinfo` to `/usr/share/zoneinfo` by default makes sense

I think that a deterministic program built and run within a single nixpkgs checkin should return the same result, regardless of environment. That means we should not have dependencies on out-of-store paths. 

Grepping for zoneinfo in nixpkgs shows that most ecosystems substitute with the tzdata package, not `/etc/zoneinfo`.
