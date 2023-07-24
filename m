From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Mon, 24 Jul 2023 05:53:53 +0000
Message-ID: <241001.c1647259632@nixpkgs.nixlore.dev>
In-Reply-To: <241001@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#issuecomment-1647259632
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't `nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources` relying on the previous tarball to build itself?

Keep reading....

https://github.com/NixOS/nixpkgs/blob/4179372632f8f5313ac8684690a0f636295e9146/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix#L95-L97

Of course, it would be better if we actually *printed* those lines, so the user could copy-paste them into the terminal:
```
  curl -L https://github.com/oriansj/stage0-posix/archive/3189b5f325b7ef8b88e3edec7c1cde4fce73c76c.tar.gz | tar -xvzf -
  mv stage0-posix-3189b5f325b7ef8b88e3edec7c1cde4fce73c76c stage0-posix-3189b5f325b7ef8b88e3edec7c1cde4fce73c76c-unstable-2023-05-02-source
  nix-store --add-fixed --recursive sha256 stage0-posix-3189b5f325b7ef8b88e3edec7c1cde4fce73c76c-unstable-2023-05-02-source
```
... but we would need a way to make sure these instructions stay "in sync" with the `fetchFromGitHub` expression used in `make-minimal-bootstrap-sources`.
