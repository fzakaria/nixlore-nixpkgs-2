From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Mon, 03 Apr 2023 15:32:40 +0000
Message-ID: <188492.c1494543503@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1494543503
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't say much for x86_64-linux-specific breakage (because all of these builds are still hanging in the queue), but aarch64-linux looks quite fine I'd say: 

A lot of stuff is transitively broken because of apipkg (but restarting the build appears to solve this, I just didn't want to manually restart every single affected job manually, see https://hydra.nixos.org/build/214454805). Same for `moto`, i.e. the home-assistant thingies seem to be false-positives as well, see https://hydra.nixos.org/build/214456540 (the cause for dependency failed).

An obvious problem is swift: https://hydra.nixos.org/build/214392116 (error is reproducible on x86_64-linux). I've never used swift, so no idea about that, but I'd say that swift isn't a sufficiently large subsystem to block on that, IMHO the swift maintainers should figure out a solution during zhf (but I'll give them a heads-up now, cc @stephank @Trundle @dduan @trepetti @dtzWill ).

So unless I missed something obvious, there don't seem to be any significant regressions, the last one - which is already fixed - is the QEMU build error.

For me this is enough to undraft this, but I'll leave it up to you to merge (perhaps we should at least await the x86_64-linux part first).
