From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Thu, 29 Sep 2022 05:56:36 +0000
Message-ID: <192886.c1261802091@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1261802091
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auroraanna if referencing the path in `environment.variables` is not enough for Nix to consider it present (maybe evaluation order here matters?), then I think you can invoke `nix-store --add-fixed` just once and then rebuild your system with that `environment.variables` hack on - this should prevent Nix from garbage-collecting that installer in the future.
