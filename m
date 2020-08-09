From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Sun, 09 Aug 2020 16:43:08 +0000
Message-ID: <94329.rc467604228@nixpkgs.nixlore.dev>
In-Reply-To: <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev> <94329.patch.872ffacd61ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#discussion_r467604228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/default.nix b/pkgs/misc/emulators/ryujinx/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      --configuration Release \
> +      --no-self-contained \
> +      --output $out/lib/ryujinx
> +    shopt -s extglob
> +
> +    makeWrapper $out/lib/ryujinx/Ryujinx $out/bin/Ryujinx \
> +      --set DOTNET_ROOT "${dotnetCorePackages.netcore_3_1}" \
> +      --suffix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath runtimeDeps}"

```suggestion
      --suffix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath runtimeDeps}" \
      ''${gappsWrapperArgs[@]}
```
