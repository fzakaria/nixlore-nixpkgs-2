From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 15:20:08 +0000
Message-ID: <100655.c770934175@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770934175
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a bit of confusion, maybe we didn't explain our system properly. All _nix_ packages (nix the package manager may run on most systems) are installed to some hashed path inside `/nix/store`, but if we only did that, nothing would be accessible, like general use programs, graphical apps, an their libraries. This is fine for non-NixOS, generally those people already have a system, they just want nix for reproducible builds. In NixOS, however, since we don't mount our system in `/usr`, we add everything we want globally accessible, such as applications for common use, libraries used by them, and some selected configuration files, as symlinks inside `/run/current-system/sw/{bin,etc,lib,share,...}`, which resolve to their actual place in `/nix/store`. We also add this to `PATH`, XDG variables and whatever we may need. In this sense, this is a NixOS idiom. What is unique about my approach is that, though `/run/current-system/sw/etc` exists, it doesn't have a cache, as none was ever needed.

I believe this is acceptable for NixOS (I did ask @jonringer if it was [here](https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768319840)), but if I got it wrong, well, there needs to be a compromise somewhere. In terms of the path, I think this would certainly the one chosen to put the cache in, the complaint I can see is against having a cache at all.

Anyway, if I understand correctly, you intend to merge this as soon as you get confirmation on this, right? I ask that you hold off a little, though, I'd like more people to test this, and maybe @jbalme can come up with something better that doesn't need a global cache.
