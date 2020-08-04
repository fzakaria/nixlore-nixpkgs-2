From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: 3.34.1 -> 3.36.3
Date: Tue, 04 Aug 2020 21:00:13 +0000
Message-ID: <94656.c668822832@nixpkgs.nixlore.dev>
In-Reply-To: <94656@nixpkgs.nixlore.dev>
References: <94656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94656#issuecomment-668822832
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we actually have plymouth on PATH?

Yeah, it should be available when `boot.plymouth.enable` is true: 
https://github.com/NixOS/nixpkgs/blob/3bc1b7bf6fae7677b096fa8128e8cc4280ef7164/nixos/modules/system/boot/plymouth.nix#L87

So sort of an accident, but means we don't need to keep plymouth in the closure I guess.

> might know better if the VT changes affect us.

Looks like they simply make sure user sessions aren't launched on GDM's designated VT (7 in our case). Don't think that should affect us at all tbh as it's already fairly unlikely for GDM to launch a session on VT7 in the first place.
