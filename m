From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 22:39:50 +0000
Message-ID: <158486.c1368554640@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1368554640
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just add `_apptainer-nixos-overriden-deafult` and `_singularity-nixos-overriden-default` into `all-packages.nix` with a cool function `pkgs.nixos`.

Now NixOS users specifying `programs.singularity.enable = true` without touching options other than `package` also enjoy the binary cache.

Update: `overrideAttrs` with `meta.description = "";` to make it less confusing when showing inside the `nix search` result.
