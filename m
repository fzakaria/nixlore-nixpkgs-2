From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/installer: give installer VM more cores
Date: Tue, 12 Jan 2021 15:34:04 +0000
Message-ID: <109042.c758738314@nixpkgs.nixlore.dev>
In-Reply-To: <109042@nixpkgs.nixlore.dev>
References: <109042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109042#issuecomment-758738314
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't access that variable in a Nix expression, that'd be impure.

You could make a special case for something like `virtualisation.cores = 0` in the VM runner script that would try insert `$NIX_BUILD_CORES` or a fallback in case that variable is empty (the VM script will also be run outside a nixosTest drv through `nixos-rebuild build-vm`).  
That would be a more complex endavour and outside the scope of this PR I think. Tests only use up to 5 cores anyways IME.
