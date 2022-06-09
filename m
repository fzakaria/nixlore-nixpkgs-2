From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 13:48:27 +0000
Message-ID: <177010.c1151144696@nixpkgs.nixlore.dev>
In-Reply-To: <177010@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#issuecomment-1151144696
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to think about the refactor. I don't like what's in `nixos/lib`, a combination of public interfaces and "utils" sprawl, so it's hard for me to like the change.

A more real problem is that the use case still depends on `netboot` stuff, which it shouldn't. It's also weird to use stuff from the `modules/installer` directory for things that aren't installer images. We should extract some of those modules' contents into new modules that the installer modules import.

The scope for this PR is mostly just adding documentation, so it already qualifies as good enough.

So I'm kinda ok with it. Perhaps someone who uses this can do the final review?
