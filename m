From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 21:19:06 +0000
Message-ID: <257780.rc1373826912@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1372774237@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1372774237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1373826912
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +    owner = "blender";
> +    repo = "blender";
> +    rev = "v${version}";
> +    hash = hashes.blender;
> +
> +    # Blender 3.3 uses submodules, but 3.5+ doesnt.
> +    # See https://projects.blender.org/blender/blender/pulls/104755
> +    fetchSubmodules = if lib.versionOlder version "3.5" then true else false;

My opinion is that it's an awkward change overall. Blender expects people to use `make` and various scripts to fetch the dependencies, which doesn't really work with this.
