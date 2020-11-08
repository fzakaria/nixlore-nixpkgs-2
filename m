From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix `extra-sandbox-paths` warning
Date: Sun, 08 Nov 2020 14:25:10 +0000
Message-ID: <103137.c723584276@nixpkgs.nixlore.dev>
In-Reply-To: <103137@nixpkgs.nixlore.dev>
References: <103137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103137#issuecomment-723584276
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will override Nix' built-in `sandbox-paths` (`/bin/sh` set to a custom busybox on Linux). When I tried the same setting, it turned out that this actually breaks Nix' own Nix build, which seems to depend on /bin/sh.
