From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 01:19:22 +0000
Message-ID: <192671.c1261628668@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1261628668
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've managed to make it work only with `please $(which <command>)`. Using just plain `please <command>` does not work for some reason. Not sure why is this the case even when `rule = ".*"` is specified. Gonna need some help with that.

You probably need something like this patch for doas: https://github.com/NixOS/nixpkgs/blob/6bcaf7ee4f4130725ff3d093ee0ff243f3af3dcd/pkgs/tools/security/doas/0001-add-NixOS-specific-dirs-to-safe-PATH.patch. Probably something here: https://gitlab.com/edneville/please/-/blob/6a42bd0c6c684b96dae97508d9f7bae8bf6a2153/src/lib.rs#L1670.
