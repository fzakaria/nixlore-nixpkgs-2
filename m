From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 23 Dec 2022 14:05:38 +0000
Message-ID: <204125.c1363980276@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1363980276
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does in fact only work with `separateDebugInfo = true`. The segfault occurs here: https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/src/gallium/drivers/iris/iris_disk_cache.c#L282 so it might have something to do with `.build-id` and the assert is optimized out? Maybe? Anyway, I'm not really in the right headspace to investigate it right now, and having debug info for graphics drivers is probably a good idea anyway, so let's enable it.
