From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Mon, 04 Apr 2022 19:50:05 +0000
Message-ID: <166838.c1087948605@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1087948605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech's [comment](https://github.com/nixos/nixpkgs/issues/166838#issuecomment-1087716102) has the answer I believe: `--build-host` and `--target-host` just tell `nixos-rebuild` where to run things *without any regard to their `system` architecture*. You need to make sure that your system configuration is cross compiled properly when going from x86_64 to i686.

When using an `i686` host as the builder you need to make sure that nixpkgs / the system configuration knows it's supposed to be built on `i686` as well.
