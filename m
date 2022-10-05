From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libajantv2: init at 16.2-bugfix5
Date: Wed, 05 Oct 2022 21:32:07 +0000
Message-ID: <194572.rc988372228@nixpkgs.nixlore.dev>
In-Reply-To: <194572.patch.a200133ecff8@nixpkgs.nixlore.dev>
References: <194572@nixpkgs.nixlore.dev> <194572.patch.a200133ecff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194572#discussion_r988372228
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libajantv2/default.nix b/pkgs/development/libraries/libajantv2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "aja-video";
> +    repo = "ntv2";
> +    rev = "v${version}";
> +    sha256 = "sha256-h5PKWMwqTeI5/EaTWkjYojuvDU0FyMpzIjWB98UOJwc=";
> +  };
> +

I would also suggest to split the outputs here for binaries and development files. It should do that automatically (in this case for `bin` and `include`+`lib`) with:
```suggestion

outputs = [ "out" "dev" ];

```
