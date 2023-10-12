From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: clarify license situation with worldline again
Date: Thu, 12 Oct 2023 19:10:14 +0000
Message-ID: <254823.c1760223578@nixpkgs.nixlore.dev>
In-Reply-To: <254823@nixpkgs.nixlore.dev>
References: <254823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254823#issuecomment-1760223578
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a bit of a conflict here between two different uses for the Nixpkgs meta.license field here — one is "what are the license terms I have to follow for this software", and the other is "is the software I am using free?".  Setting the license to just MIT is technically correct, but only for the first interpretation of what meta.license means, because the software is certainly not free, and people will rely on allowUnfree to prevent them from accidentally using unfree software, even with permissively licensed binaries.

So I think the best thing to do would be to set the license field to both mit and unfreeRedistributable, and then people can make their own decision about how to interpret that using allowUnfreePredicate, but won't end up accidentally depending on proprietary software.
