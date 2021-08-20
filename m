From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Fri, 20 Aug 2021 22:09:00 +0000
Message-ID: <134952.c902982538@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-902982538
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, your `nixosConfigurations` should not be under packages, but a top-level attribute. `nixosConfigurations` declare their system by passing `system = "<arch>-linux"; ` to `nixpkgs.lib.nixosSystem`. EDIT: or via `nixpkgs.hostPlatform` in `hardware-configuration.nix`, since NixOS 22.11.
