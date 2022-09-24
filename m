From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Sat, 24 Sep 2022 18:46:51 +0000
Message-ID: <192799.c1257041948@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1257041948
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my setup a load limit twice the cores is too high. It is more likely that my machines run out of memory or starting to swap.
I think we have to introduce `NIX_LOAD_LIMIT` first (see https://github.com/NixOS/nix/pull/6855) or set the value to a more conservative value, e.g. `NIX_LOAD_LIMIT=$(ncores)`.
