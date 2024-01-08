From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 22:58:00 +0000
Message-ID: <190129.rc1445449873@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445449873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +    mkdir "$out"
> +
> +    pushd "artifacts/${targetArch}/Release"
> +    for archive in *.tar.gz
> +    do
> +      target=$out/''${archive%.tar.gz}
> +      mkdir "$target"
> +      tar -C "$target" -xzf "$(pwd)"/$archive

```suggestion
      tar -C "$target" -xzf "$PWD/$archive"
```
