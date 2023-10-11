From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Wed, 11 Oct 2023 19:00:10 +0000
Message-ID: <199705.c1758333705@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1758333705
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-instantiate --attr darwin.linux-builder --show-trace` error.

I found that `nixos/modules/profiles/macos-builder.nix` disables NixOS modules that reference stateVersion, but disabling `nixos/modules/config/users-groups.nix` doesn't work because that results in `error: The option 'boot.initrd.systemd.groups' does not exist.`. It seems users/groups is a bit too low-level of a module to disable.

I'm out of ideas for today.
