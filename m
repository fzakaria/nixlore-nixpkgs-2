From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Thu, 03 Aug 2023 03:30:11 +0000
Message-ID: <245509.rc1282602822@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1281935698@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1281935698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1282602822
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8,6 +8,16 @@
> [...]
> +      inherit (bootstrap) flit-core;
> +    });
> +    build = toPythonModule (callPackage ../development/python-modules/bootstrap/build {
> +      inherit (bootstrap) flit-core installer;
> +    });
> +  };
> +
>    bootstrapped-pip = toPythonModule (callPackage ../development/python-modules/bootstrapped-pip { });

I like this for consistency, but I am hoping instead to leave this here and pursue deprecating this for Python 3. I just need to think of a good way to do it (docs, warnings, something else). Opinions appreciated.
