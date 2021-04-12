From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 12 Apr 2021 19:29:37 +0000
Message-ID: <119029.c818075417@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818075417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to prevent a nix-shell from accessing /run?

I think that's okay, and probably not affect the behavior.

> Or force rebuilding of all dependencies?

`nix-build -E 'import <nixpkgs> {}; pkgs.nextcloud-client' --check`  for nix <2.4
`nix build .#nextclout-client --rebuild` nix >=2.4
