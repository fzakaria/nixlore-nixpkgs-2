From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernels 2021-11-06
Date: Wed, 10 Nov 2021 10:22:35 +0000
Message-ID: <144921.c964990844@nixpkgs.nixlore.dev>
In-Reply-To: <144921@nixpkgs.nixlore.dev>
References: <144921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144921#issuecomment-964990844
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything which stops backporting these updates (without 5.15.1, which inclusion is apparently blocked) to 21.05?

Note that the default kernel for 21.05 is 5.10.y, and the 5.10.77 version, which is there at the moment, is severely broken at least for the `nouveau` driver users (although other drivers can be affected too, because the offending change is in the drm core code). The broken change is reverted in 5.10.78: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=linux-5.10.y&id=bbc920fb320f1c241cc34ac85edaa0058922246a
