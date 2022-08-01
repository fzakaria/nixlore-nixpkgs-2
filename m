From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 18:39:20 +0000
Message-ID: <181723.rc934810950@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913728@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934810950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    owner = "mhx";
> +    repo = "dwarfs";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-bGJkgcq8JxueRTX08QpJv1A0O5wXbiIgUY7BrY0Ln/M=";
> +  };
> +
> +  # Needs tagged git repo for generating some files

> path of least resistance

That would be to remove https://github.com/mhx/dwarfs/blob/main/cmake/version.cmake#L22-L30 and set the variables via ``-D <var>=<value>``. That won't be a mess, so please go that route.

> I don't think making a Git repo is too far fetched (in fact, [we do it in some other packages](https://cs.github.com/NixOS/nixpkgs?q=%22git+init%22)).

That is a very weak argument in nix because code is not always everywhere up to date.
