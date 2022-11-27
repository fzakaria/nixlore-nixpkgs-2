From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{11,12,13,14}: remove stdenv override
Date: Sun, 27 Nov 2022 12:51:37 +0000
Message-ID: <184408.c1328240319@nixpkgs.nixlore.dev>
In-Reply-To: <184408@nixpkgs.nixlore.dev>
References: <184408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184408#issuecomment-1328240319
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see the override introduced in https://github.com/NixOS/nixpkgs/commit/0a8334d5a0097d7235edfc12ff216cce87aa5a2c without any comment on that; maybe @ggreif or @primeos recall why.

Good question, that should've been documented - sorry... :o Seems like I manually merged https://github.com/NixOS/nixpkgs/pull/94204 but it isn't documented there either. I assumed that the default `stdenv` on `i686` was older and that GCC 7 was required to avoid a compilation error but as of 0a8334d5a0097d7235edfc12ff216cce87aa5a2c the default GCC was 9 on both architectures. I guess dropping it should be fine then. Seems like I also dropped if for `llvmPackages_git` (https://github.com/NixOS/nixpkgs/pull/120780) / didn't copy it over.
**Edit:** It's of course also possible that compilation failed with GCC 9 but testing that is probably not worth it.

Thanks for the overdue cleanup :)
