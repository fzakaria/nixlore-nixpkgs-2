From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Tue, 02 Nov 2021 18:10:21 +0000
Message-ID: <140792.c958003011@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-958003011
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A potential solution is to override this setting in `release.nix`.
There's a bunch of wiring in between that needs to pass this bit of info along, but that could be done.
Invocations via `pkgs.nixosTests` would be unaffected by this, but it only works as long as hydra doesn't build package tests, which it should though: https://github.com/NixOS/nixpkgs/issues/136026
Maybe it needs to be a developer-only feature for now :(
