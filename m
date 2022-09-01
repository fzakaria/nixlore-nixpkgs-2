From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwmbar: init at unstable-2021-12-22
Date: Thu, 01 Sep 2022 22:25:28 +0000
Message-ID: <189354.rc961149547@nixpkgs.nixlore.dev>
In-Reply-To: <189354.patch.ecb591bcaf02@nixpkgs.nixlore.dev>
References: <189354@nixpkgs.nixlore.dev> <189354.patch.ecb591bcaf02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189354#discussion_r961149547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwmbar/default.nix b/pkgs/applications/misc/dwmbar/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "unstable-2021-12-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "thytom";
> +    repo = "dwmbar";
> +    rev = "574f5703c558a56bc9c354471543511255423dc7";
> +    sha256 = "sha256-IrelZpgsxq2dnsjMdh7VC5eKffEGRbDkZmZBD+tROPs=";
> +  };

```suggestion
  };
  
  postPatch = ''
    substituteInPlace dwmbar \
      --replace 'DEFAULT_CONFIG_DIR="/usr/share/dwmbar"' 'DEFAULT_CONFIG_DIR="$out/share/dwmbar"'
  ''
```
