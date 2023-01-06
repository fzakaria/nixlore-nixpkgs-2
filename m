From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Fri, 06 Jan 2023 20:37:10 +0000
Message-ID: <144747.c1374104787@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1374104787
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use this patch to build shared library for ubuntu with older glibc, and can confirm it works.
Here is the overlay: https://github.com/CertainLach/VivePro2-Linux-Driver/blob/master/nix/oldGlibc.nix

If nixpkgs is switched to original one here: https://github.com/CertainLach/VivePro2-Linux-Driver/blob/master/flake.nix#L4
Then `nix build .#driver-proxy-release` will fail with the inifinite recursion error
