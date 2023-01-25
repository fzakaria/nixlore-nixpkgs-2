From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Wed, 25 Jan 2023 18:38:42 +0000
Message-ID: <212086.c1404059617@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1404059617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't happen very often but clearly often enough to pose a real problem. The correct solution here would've been to switch this package to use the latest working minor instead of the main package when that was updated instead of just letting it break (which is not very difficult as it is an argument passed in `linux-kernels.nix`).
If the package is changed to use an upstream tarball I still argue that it should not be pulled in automatically by adding `bcachefs` to `boot.supportedFilesysyems` because NixOS does not have a policy of shipping its users known-vulnerable software in an obscured manner.
