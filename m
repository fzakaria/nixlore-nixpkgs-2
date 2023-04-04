From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Tue, 04 Apr 2023 23:07:33 +0000
Message-ID: <222254.rc1157850612@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1152340147@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1152340147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1157850612
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pname = "gnome_extensions_cli";
> +    inherit version;
> +    hash = "sha256-4eRVmG5lqK8ql9WpvXsf18znOt7kDSnpQnLfy73doy4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];

Oh it's probably because you are fetching from PyPI instead of from GitHub. PyPI tarballs are often missing tests if they are separate from the package folders. If this doesn't get tests, it's not that big of a deal though (just always nice to have of course)
