From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixos-enter: fix resolv.conf error handling and cleanup
Date: Sun, 20 Mar 2022 04:58:58 +0000
Message-ID: <164735.c1073168530@nixpkgs.nixlore.dev>
In-Reply-To: <164735@nixpkgs.nixlore.dev>
References: <164735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164735#issuecomment-1073168530
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the `install: cannot create directory '/mnt/sd/etc/static': File exists` error was not caused by filesystem corruption, like I originally thought. Instead it is caused by a "broken" symlink. On one of my systems, `/mnt/root/etc/static` links to `/nix/store/671pk7vj9s9fvx60hprfcqj9nnir9029-etc/etc`, which exists in `/mnt/root/nix/store` but not in the host's Nix store. Once a new system closure is installed, this error goes away because the closure also exists in the host's store, and therefore the symlink is no longer "broken".

I guess this isn't too much of a problem as long as the error is just ignored, but it is a little annoying.
