From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: build from source and enable python bindings
Date: Thu, 22 Apr 2021 21:06:24 +0000
Message-ID: <119997.rc618738562@nixpkgs.nixlore.dev>
In-Reply-To: <119997.rc618677709@nixpkgs.nixlore.dev>
References: <119997@nixpkgs.nixlore.dev> <119997.rc618677709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119997#discussion_r618738562
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -1,8 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lief-project";
> +    repo = "LIEF";
> +    rev = version;
> +    sha256 = "DgsTrJ2+zdXJK6CdDOan7roakaaxQiwrVeiQnzJnk0A=";
> +  };
> +
> +  outputs = [ "out" "py" ];

I don't want to split these up because we disable the cmakeConfigure stuff, so the generated pkgconfig won't pick up the prefix (I had to patch this in manually).

I also don't want to delete the static file because I don't know if it's used by anything.
