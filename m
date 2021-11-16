From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 16 Nov 2021 21:20:43 +0000
Message-ID: <137028.c970688865@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-970688865
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give a detailed overview of the previous design, the design you’d like to see and the tradeoffs?

There's no conclusion yet, but here are the possible requirements:
- You should be able to change your SANE config without getting a new user session and environment vars
- You shouldn't need to run a wrapper like `sane-wrap simple-scan`
- `LD_LIBRARY_PATH` shouldn't affect other programs.
- Overlays are not an option to avoid affecting other packages.

<hr>

Maybe we could use `environment.etc` and point `SANE_CONFIG_DIR` there? The tradeoff being some configuration changes would still need fresh envvars. Also that doesn't solve the `LD_LIBRARY_PATH` affecting other programs part.
