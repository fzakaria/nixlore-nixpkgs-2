From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Mon, 17 Jan 2022 22:06:21 +0000
Message-ID: <155077.c1014916748@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1014916748
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've done a bit of digging, and `xnu` from `apple-source-releases/macos-11.0.1.nix` is overwritten by `apple-source-releases/default.nix`. Even in a nix repl, `darwin.xnu.src` returns `3789.70.16`, and there's no way to access it through the darwin attrset. My ugly solution is to pass in `macosPackages_11_0_1` and use it directly from there if its running on Aarch64. There's definitely some soundness issues when we're overriding `macosPackages_11_0_1` with older versions even on M1, but that's outside the scope of this PR.
