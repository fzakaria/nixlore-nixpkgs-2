From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Tue, 18 Jul 2023 19:00:22 +0000
Message-ID: <241001.c1640805192@nixpkgs.nixlore.dev>
In-Reply-To: <241001@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#issuecomment-1640805192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The advantage is pretty obvious, but I think there is a downside where bootstrapping becomes harder if cache.nixos.org were to disappear or lost those files.

If that happens, the build will fail with an error message which tells the user that they can resume the build without `cache.nixos.org` by running `nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources`, which will be byte-for-byte identical to the file expected from `cache.nixos.org` (it's a `nar` archive containing only source code).

It's impossible to give instructions like this for our current binary-bootstrap scheme.  That's one of the major benefits of the minimal-bootstrap work.

Ultimately, this will allow `tarballs.nixos.org` to be reduced to nothing more than a cache.  We might someday be able to retire it and have `cache.nixos.org` take over all of its duties!
