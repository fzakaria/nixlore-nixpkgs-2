From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 13:25:11 +0000
Message-ID: <121425.rc624694776@nixpkgs.nixlore.dev>
In-Reply-To: <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.patch.52985b94e112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624694776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
> @@ -0,0 +1,181 @@
> [...]
> +          lib.forEach (lib.range 0 15) (minor: "macosx_10_${builtins.toString minor}_x86_64");
> +        "aarch64-linux" = [
> +          "manylinux1_aarch64"
> +          "manylinux2010_aarch64"
> +          "manylinux2014_aarch64"
> +        ];
> +      };
> +      platforms = if sysToPlatforms ? "${targetSystem}" then sysToPlatforms."${targetSystem}" else throw ''

Does this work for non manylinux wheels? The only system I can think of right now that uses this is alpine and I am not sure if nixos static is that or still manylinux.
