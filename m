From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: cryptography package version mismatch
Date: Mon, 27 Feb 2023 16:51:46 +0000
Message-ID: <178344.c1446682189@nixpkgs.nixlore.dev>
In-Reply-To: <178344@nixpkgs.nixlore.dev>
References: <178344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178344#issuecomment-1446682189
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this same breakage is happening again, except this time due to some combination of:
- awscli2 version update from 2.10.0 -> 2.10.1: https://github.com/NixOS/nixpkgs/commit/a0e76d80c628d634e7bf346ef7fa778c2899d54e
- cryptography version update: https://github.com/NixOS/nixpkgs/commit/8e69a97f5101c64286ba23d4ce830a66ef4883ad

1. This specific build failure should be fixed
2. Bigger picture: Shouldn't an issue like this be caught _before_ getting merged into master or promoted to nixos-unstable branch? I'm confused and surprised that this keeps happening.

EDIT: Oh, I see someone else beat me to this - https://github.com/NixOS/nixpkgs/pull/218602
