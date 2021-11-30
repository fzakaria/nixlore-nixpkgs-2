From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsos: init at 0.7.19
Date: Tue, 30 Nov 2021 16:12:29 +0000
Message-ID: <147771.c982786778@nixpkgs.nixlore.dev>
In-Reply-To: <147771@nixpkgs.nixlore.dev>
References: <147771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147771#issuecomment-982786778
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bash completion isn't installed because you never call the postInstall phase from installPhase. I've fixed it for you in [this patch](http://0x0.st/-hoi.txt). I also added busybox as a dependency because otherwise xsos couldn't find `runlevel`

thanks for that. Hopefully busybox doesn't pollute the path with different tools. I've seen this happen with installing stuff via nix-env , you think your getting a tool from core utils etc etc, but it's actually coming from busy box itself due to name collisions on the path... ordering is important here, and can be darn confusing..... Is there a version of runlevel that isn't the cut down, limited functionality version that busy-box provides.
