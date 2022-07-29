From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 29 Jul 2022 13:28:14 +0000
Message-ID: <180732.rc933265841@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932591568@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r933265841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl3w/default.nix b/pkgs/development/libraries/gl3w/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "skaslev";
> +    repo = pname;
> +    rev = "5f8d7fd191ba22ff2b60c1106d7135bb9a335533";
> +    hash = "sha256-qV/PZmaP5iCHhIzTA2bE4d1RMB6LzRbTsB5gWVvi9bU=";
> +  };
> +
> +  nativeBuildInputs = [ python3 cmake ];
> +  propagatedBuildInputs = [ libglvnd.dev libGLU.dev ];

It is a proper use but its not good coding style from upstream.

Would the following work? I am unsure right now.

```suggestion
  propagatedBuildInputs = [ libglvnd libGLU ];
```
