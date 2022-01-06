From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: copy channels before system eval
Date: Thu, 06 Jan 2022 10:30:20 +0000
Message-ID: <153620.c1006455086@nixpkgs.nixlore.dev>
In-Reply-To: <153620@nixpkgs.nixlore.dev>
References: <153620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153620#issuecomment-1006455086
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `nix-build` has trouble adding files from the channel because it gets a `/nix/store/...` path (from `NIX_PATH`), which doesn't exist in the `/mnt` store, which serves as its "evaluation store" as well. `nix-env --store -p` solves this by copying those files over.
