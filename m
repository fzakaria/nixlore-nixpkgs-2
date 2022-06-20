From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:23:11 +0000
Message-ID: <177578.rc901923988@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158153@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901923988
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

Oh, I thought you were referring to the standard `mkDerivation` attribute called `extraBuildInputs`.

The parameters to the derivation, like your `extraBuildInputs` one, are passed in where it is called from `top-level/all-packages.nix`.  Basically `all-packages.nix` would have a line like this:

```nix
{
  # ...
  godot-mono = callPackage ../development/tools/godot/mono { extraBuildInputs = [ mono dotnet-sdk ]; };
  # ...
}
```

Why would you want that?
