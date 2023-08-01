From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scdoc does not work as `nativeBuildInputs` with `strictDeps = true`
Date: Tue, 01 Aug 2023 18:50:51 +0000
Message-ID: <245645.c1660897072@nixpkgs.nixlore.dev>
In-Reply-To: <245645@nixpkgs.nixlore.dev>
References: <245645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245645#issuecomment-1660897072
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's looked for with the for build pkg-config, so you need `depsBuildBuild = [ pkg-config ];` for the correct env vars to be populated
https://codeberg.org/dnkl/yambar/src/commit/78f7b60e1308d9f6c879b5cbae2dadba4fa88762/doc/meson.build#L3

https://github.com/NixOS/nixpkgs/blob/ef6bed5e8ba9e06b5d8bbb30563a142fc75908b6/pkgs/applications/misc/mako/default.nix#L17-L18
