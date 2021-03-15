From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Mon, 15 Mar 2021 22:41:39 +0000
Message-ID: <116460.rc594732174@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.5c9ab9faf828@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.5c9ab9faf828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r594732174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ftgl/default.nix b/pkgs/development/libraries/ftgl/default.nix
> @@ -1,40 +1,49 @@
> [...]
> +  ] ++ (if stdenv.isDarwin
> +        then [
> +          OpenGL
> +        ]
> +        else [
> +          libGL
> +          libGLU
> +        ]);

```suggestion
  ] ++ (if stdenv.isDarwin then [
    OpenGL
  ] else [
    libGL
    libGLU
  ]);
```
