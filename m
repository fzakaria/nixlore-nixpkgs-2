From: "jspaalan" <jspaalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Sun, 20 Jun 2021 09:36:19 +0000
Message-ID: <126141.c864526378@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-864526378
X-GitHub-Login: jspaalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I'm also currently using a similar workaround. By using a minimal configuration the only derivation that is currently causing the issue in my install-phase config is mailcap-2.1.52. I noticed that by finding the derivations in /mnt/nix/store which have .lock files in place point out at least some of such problematic derivations and they can be fixed by nix-store --repair-path.
