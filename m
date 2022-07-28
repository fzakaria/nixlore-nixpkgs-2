From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 19:05:50 +0000
Message-ID: <180732.rc932580841@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932580841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,229 @@
> [...]
> +    aubio
> +  ] ++ (lib.optionals withTauWidget [
> +    qtwebengine
> +  ]) ++ (lib.optionals withImGui [
> +    gl3w
> +    SDL2
> +    fmt
> +  ]);

```suggestion
  ] ++ lib.optionals withTauWidget [
    qtwebengine
  ] ++ lib.optionals withImGui [
    gl3w
    SDL2
    fmt
  ];
```
