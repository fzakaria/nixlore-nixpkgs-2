From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Sat, 15 Oct 2022 09:33:25 +0000
Message-ID: <172736.c1279705626@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1279705626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is Nix configuration for the nix-shell image (e.g. /etc/nix/nix.conf) accessible? I use custom substituters, hash-mirrors, netrc-file, ...).

We should reuse the NixOS module for that (after splitting out the nix-daemon part), but that part has not been implemented yet. It's within reach, but maybe not something for "v1" of this feature, although I'd be happy to review it.
In the meanwhile we should allow you to extend the `fakeRootCommands` so you can write to `/etc` yourself.
