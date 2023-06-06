From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: current system in binfmt.emulatedSystems breaks with Too many levels of symbolic links
Date: Tue, 06 Jun 2023 04:29:55 +0000
Message-ID: <218465.c1577886755@nixpkgs.nixlore.dev>
In-Reply-To: <218465@nixpkgs.nixlore.dev>
References: <218465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218465#issuecomment-1577886755
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's about having the current system listed in `boot.binfmt.emulatedSystems`. I also ran into this when converting an existing `x86_64-linux` install to `aarch64-linux` (the original config had `aarch64-linux` in `boot.binfmt.emulatedSystems`). We just need to add a simple assertion to fix this.
