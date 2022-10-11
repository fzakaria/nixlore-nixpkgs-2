From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.400 -> 6.0.401
Date: Tue, 11 Oct 2022 01:02:13 +0000
Message-ID: <191962.rc991731019@nixpkgs.nixlore.dev>
In-Reply-To: <191962.patch.328fe3216125@nixpkgs.nixlore.dev>
References: <191962@nixpkgs.nixlore.dev> <191962.patch.328fe3216125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191962#discussion_r991731019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -121,6 +122,24 @@ stdenv.mkDerivation (finalAttrs: rec {
>        "aarch64-darwin" = "osx-arm64";
>      };
>  
> +    updateScript =
> +      if type != "sdk" then

Why not add the update script only for `type == "sdk"` then? This currently prints the warning whenever I try to update GNOME with

```
nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")'
```
