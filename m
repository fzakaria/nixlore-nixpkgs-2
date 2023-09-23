From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: move common implementation to generic.nix
Date: Sat, 23 Sep 2023 20:39:30 +0000
Message-ID: <256961.c1732404887@nixpkgs.nixlore.dev>
In-Reply-To: <256961@nixpkgs.nixlore.dev>
References: <256961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256961#issuecomment-1732404887
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change should cause zero rebuilds, including pkgsCross. Unfortunately, `nixpkgs-review` does not currently support settings `crossSystem`, but at least `pkgsCross.gnu64.docker` is the same as before (on `aarch64-linux`).

For context, things that are different between Go versions as they are packaged right now:
- Obviously version and hash strings.
- Go bootstrap toolchain depends on the version and platform being built for.
- Patch sets are slightly different in each version, I’ve opted for accepting patches as an argument for convenience.
- Each version needs corresponding `buildGoModule`.
- Before 1.20 we had to remove `pkgs/obj`.
- Since 1.21 we need to copy `go.env`.
