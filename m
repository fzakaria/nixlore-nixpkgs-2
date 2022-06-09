From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 13:16:09 +0000
Message-ID: <177010.c1151106562@nixpkgs.nixlore.dev>
In-Reply-To: <177010@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#issuecomment-1151106562
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version, which now also fixes the tests. The commit message and PR description is also updated.

I'm still not entirely sure if I like this more.

My main annoyance with the current approach in `master` was that the function wasn't really exposed standalone, it wasn't really possible to use this without importing the profile, and just having that "trampoline profile" felt a bit silly too.

I'm still a bit unsure if I like the current state. Maybe only having it availabe in the profile is fine, as we need the profile due to all the underlying system config requirements anyways?

Another idea would be to just move the kexecTree generation into `nixos/modules/installer/netboot/netboot.nix`, alongside the other functions there - and have `nixos/release.nix` use them, instead of writing its own `makeNetboot`?
