From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sun, 20 Feb 2022 14:56:54 +0000
Message-ID: <156739.c1046255649@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046255649
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so you are using a toolchain which is half ubuntu and half nix. That cannot work. I suspect that your issue disappears if you try inside `nix-shell` (but not necessarily --pure, which allows you to keep other ubuntu-installed tools).
Compilers provided by nixpkgs are only meant to work within nix-shell. They only happen to work by chance in simple situation when you install them. See a related problem https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F

My advice: don't install compilers with nix-env or home-manager at all. This will force you to use nix-shell. If thinking about nix-shell is too annoying, there is tooling to improve your workflow. To name a few: direnv, nix-direnv and lorri.
