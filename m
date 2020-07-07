From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Tue, 07 Jul 2020 17:17:20 +0000
Message-ID: <92229.c655006532@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-655006532
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not worried about it being in the closure, but I am worried about it tainting `PATH` (if we start wrapping every binary from every completion or function, `PATH` would grow to the point that we could conceivably reach `PATH_MAX`).

I think the current approach (with `sed`) is the way to go until I get around to my `substituteAll` plan.
