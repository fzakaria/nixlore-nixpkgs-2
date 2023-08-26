From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 07:01:49 +0000
Message-ID: <251365.rc1306357826@nixpkgs.nixlore.dev>
In-Reply-To: <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306357826
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    };
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
> +  '';
> +
> +  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook ];

```suggestion
  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook
    util-linux  # for `rev`
  ];
```
