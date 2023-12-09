From: "xvrqt" <xvrqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Sat, 09 Dec 2023 22:36:08 +0000
Message-ID: <255577.c1848768522@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#issuecomment-1848768522
X-GitHub-Login: xvrqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bought a license to try studio version;  it builds fine, but upon running it complains that it can't copy the license file into the read-only `/nix/store` path (makes sense). 

It seems like a recreation of an older issue: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-921918602 where davinci-resolve reverts to its `/nix/store` location no matter where it is run from. This was seeming solved by wrapping it in a FHS location built for davinci using https://github.com/NixOS/nixpkgs/blob/bcd452a5544131d486eac0493002d2341b3af022/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix. 

The issue was brought up again in https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075642604 where the work around was to use `extraBwrapArgs` to bind the license file to a writeable location in the FHS. However this is failing for me :[ 

I am installing it via a standalone home-manager installation, and pulling nixpkgs-unstable via a flake.
Installing it as a `systemPackages` on my NixOS configuration produces the same error.

`bwrap: Can't create file at /nix/store/kxy0cl1p0f9nr6gf46gzc1jx42f48kzw-davinci-resolve-studio-18.6.3/.license: Is a directory`

I'm pretty green to NixOS so I'm trying to understand `buildFHSEnv` better to see why davinci isn't running from there, but would appreciated if someone more knowledgeable would take a look.
