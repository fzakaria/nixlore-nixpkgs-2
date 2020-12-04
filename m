From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarball: backport nixos-search's subsets for JSON generation
Date: Fri, 04 Dec 2020 16:01:42 +0000
Message-ID: <105857.c738864844@nixpkgs.nixlore.dev>
In-Reply-To: <105857@nixpkgs.nixlore.dev>
References: <105857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105857#issuecomment-738864844
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this would affect bash completion for `nix-build -A` at all as that simply evaluates the specified Nix file itself.

AFAICT, this file is only used in the build script of `pkgs/top-level/make-tarball.nix` and the only user of this expression's output I know of is Repology.  

`nix search` might be using it but it's pretty fast and the amount of packages in the JSON "only" increased by ~13%; if something were to use it, the slowdown would not be all that significant.
