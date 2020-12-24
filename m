From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: normalize arch to GOARCH
Date: Thu, 24 Dec 2020 16:20:21 +0000
Message-ID: <106703.c750920981@nixpkgs.nixlore.dev>
In-Reply-To: <106703@nixpkgs.nixlore.dev>
References: <106703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106703#issuecomment-750920981
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If GOARCH is taking on a significance beyond `Go`, we might move to the lib to match the GCC arch and darwin arch, CC @matthewbauer

It does seems so. Taking it from a package is not a problem here. I'm pretty sure that container stuff is strict in `pkgs.go` ;). We could extract it as a function or add it directly into `cpuTypes`. Having all this info in one place seems nice. With `cpuTypes` we remove the need for an extra function. Which is more like a table really. One big table is probably easier to understand than a join of two.
