From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 07:28:40 +0000
Message-ID: <109001.c757674131@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-757674131
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are just the pkg versions though, not the modules we care about. The old modules are not actually in the drv but they're still being evaluated in `boot.extraModulePackages` for some odd reason.

If you remove the `throw` from `pkgs/os-specific/linux/zfs/default.nix`, the package now evals to a string when incompatible which obviously breaks regular use of the package but in our bugged case, zfsStable (=string) can now be evaluated (doesn't matter that it's not a drv) and then zfsUnstable is put in `boot.extraModulePackages`.  
Is there a rogue seq somewhere perhaps?
