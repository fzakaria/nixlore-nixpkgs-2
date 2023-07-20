From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:50:04 +0000
Message-ID: <244531.r1540012482@nixpkgs.nixlore.dev>
In-Reply-To: <244531@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#pullrequestreview-1540012482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your uki.nix is wrong and i get `uki> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 3: /nix/store/pnsds7iabljgzkbfqsxkzyadargngc9x-systemd-aarch64-unknown-linux-gnu-253.5/lib/systemd/ukify: cannot execute binary file: Exec format error`

`systemdUkify = pkgs.systemd.override {`
should be
`systemdUkify = pkgs.buildPackages.systemd.override {`
because you're intending to run it during the build
