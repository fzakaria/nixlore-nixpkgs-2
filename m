From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 13:58:13 +0000
Message-ID: <121425.rc624699565@nixpkgs.nixlore.dev>
In-Reply-To: <121425.rc624694776@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev> <121425.rc624694776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#discussion_r624699565
X-GitHub-Login: DavHau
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

Oh, I haven't even known about linux wheels until you mentioned it. Added them via 5893d09cccbddc8c44848750554595c64e73082a
