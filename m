From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-channel: only try to remove the nix-channel binary if it exists
Date: Mon, 24 Jul 2023 06:49:59 +0000
Message-ID: <245038.c1647314700@nixpkgs.nixlore.dev>
In-Reply-To: <245038@nixpkgs.nixlore.dev>
References: <245038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245038#issuecomment-1647314700
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think the issue is that https://github.com/NixOS/nixpkgs/blob/d75ba3d7a2b5c4952f89f498e435cb5648c0f0cb/nixos/modules/config/users-groups.nix#L678C55-L678C64 references `postBuild` from https://github.com/NixOS/nixpkgs/blob/d75ba3d7a2b5c4952f89f498e435cb5648c0f0cb/nixos/modules/config/system-path.nix#L176, so it also inherits the `rm [...]` part
