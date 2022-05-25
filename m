From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 25 May 2022 17:37:03 +0000
Message-ID: <120479.rc881942484@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.81c384a4c02f@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.81c384a4c02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r881942484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -1,64 +1,123 @@
> [...]
> +    owner  = "ManimCommunity";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "l5JiFWCMQbGnwRRtYzCHBXdVzWBrTNPdcIYaAt/wRNA=";
>    };
>  
> -  patches = [ ./remove-dependency-constraints.patch ];
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  nativeBuildInputs = [
    python3.pkgs.poetry-core
  ];
```
