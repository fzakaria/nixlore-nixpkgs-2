From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: remove implicit profiles/all-hardware
Date: Sun, 04 Jul 2021 08:28:48 +0000
Message-ID: <128532.c873545998@nixpkgs.nixlore.dev>
In-Reply-To: <128532@nixpkgs.nixlore.dev>
References: <128532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128532#issuecomment-873545998
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we ever use the `nixos/modules/installer/sd-card/sd-image.nix` module directly to build any official images. If so, this change might break those images. If not, then this PR should be safe to merge.

I agree with the thought about the `installer/` directory. Perhaps a better approach would be to extract the base image stuff into a new module (maybe in `nixos/modules/profiles/base-sd-image.nix` or something like that). Then `nixos/modules/installer/sd-card/sd-image.nix` can import this module.
