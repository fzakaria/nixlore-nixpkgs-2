From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Wed, 26 Jul 2023 13:51:18 +0000
Message-ID: <243867.c1651852738@nixpkgs.nixlore.dev>
In-Reply-To: <243867@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#issuecomment-1651852738
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the patch is a bit gross - the reason for it is that a newer version of `gopsutil` is needed to fix the build on newer versions of mac os aarch64. This is actually due to `go-m1cp` which is updated in newer versions of `gopsutil`.
The large number of changes in `go.sum` are a result of running `go mod tidy` which seems to have removed a lot of unused old versions of packages (my guess is noone has run this upstream in a while). This isn't necessary and probably doesn't actually save any time so I can remove it to make the patch cleaner if you like?

I ran:
- `go get -u github.com/shirou/gopsutil/v3`
- `go mod tidy`
