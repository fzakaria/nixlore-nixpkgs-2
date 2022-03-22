From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pxz: use upstream's Makefile
Date: Tue, 22 Mar 2022 13:06:06 +0000
Message-ID: <165264.c1075155602@nixpkgs.nixlore.dev>
In-Reply-To: <165264@nixpkgs.nixlore.dev>
References: <165264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165264#issuecomment-1075155602
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure we want to go this route, but because I'm curious, here's a simple fix for the output being lost in these scenarios (`--help`, `--version`, to pipe): d29d8c18d00c51dc704855f02357e10263a2263b .  VERSION change is parent, FWIW.  With these changes, the version test passes.

---

While the existing behavior would help make `pxz` a more transparent replacement for `xz` (think I've seen other wrapper/replacement tools behaving kinda like this on purpose), this doesn't seem intentional.  And since it invokes `xz`'s output anyway I'd expect most checks (grep for version, or feature maybe) would still work.

--

Or we could drop the version test (but fix version anyway?).
