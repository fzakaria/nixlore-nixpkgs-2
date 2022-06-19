From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:23:12 +0000
Message-ID: <177578.rc901170844@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158153@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901170844
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    buildDescription = "mono build";
> +
> +    glue = callPackage ./glue.nix {};
> +
> +    make-deps = callPackage ./make-deps.nix {};
> +  };
> +
> +  nativeBuildInputs = base.nativeBuildInputs ++ [ mono dotnet-sdk ];

so instead of:
```nix
nativeBuildInputs = base.nativeBuildInputs ++ [ mono dotnet-sdk ];
```
do:
```nix
extraNativeBuildInputs = [ mono dotnet-sdk ];
```
?

I wonder why this property exists, given that nativeBuildInputs can simply be overridden...  And is there a reason to prefer the "extra" variant?
