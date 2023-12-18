From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: is the code for kvm-intel/kvm-amd still needed?
Date: Mon, 18 Dec 2023 14:33:11 +0000
Message-ID: <112983.c1860658683@nixpkgs.nixlore.dev>
In-Reply-To: <112983@nixpkgs.nixlore.dev>
References: <112983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112983#issuecomment-1860658683
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the module and so far have noticed no ill effects.

If this does get removed, it should come with a stopping / critical (whatever the Nix terminology is) warning upon `nixos-generate-config` with `kvm-*` in the existing `hardware-configuration.nix`

Its been a default so far, and if it ceases to be a default, users who depend on it for a remote system and do a `nixos-generate-config` will lose remote access upon the next rebuild+reboot, with no way to revert to the previous generation.
