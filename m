From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 23:47:16 +0000
Message-ID: <118000.c810649926@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-810649926
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-rmcgibbo @rmcgibbo I addressed 3/4 of the nixpkgs-hardening suggestions in 92949f7. The `unnecessary-parallel-building` warning doesn't seem correct to me however. https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md claims that cmake has this on by default, but I can definitely see that `enableParallelBuilding = true;` makes a difference in the build, so it is not in fact redundant.

I suppose this also brings up the question: do we want `enableParallelBuilding = true;` for this derivation at all? It makes builds go a lot faster in my experience esp. helpful in development, but this may not be an issue on eg hydra.
