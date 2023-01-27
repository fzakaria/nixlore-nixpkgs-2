From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yark: 1.2.3 -> 1.2.4
Date: Fri, 27 Jan 2023 13:45:07 +0000
Message-ID: <212533.rc1088977632@nixpkgs.nixlore.dev>
In-Reply-To: <212533.rc1086216089@nixpkgs.nixlore.dev>
References: <212533@nixpkgs.nixlore.dev> <212533.rc1086216089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212533#discussion_r1088977632
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
> @@ -1,26 +1,52 @@
> [...]
> -    sha256 = "sha256-KMnQpEH2Z19Y0jBjqx2rZjmlle2M9bcuDCjDIljQEYY=";
> +    sha256 = "fdd50d0e832b4522cbe24433f42ed571a1f199f571c1d0c98472b94a501db9cf";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'requests = "^2.28.2"' 'requests = "*"'
> +  '';

yes, it works. I didn't know about that hook. Thanks!
