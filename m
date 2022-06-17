From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Fri, 17 Jun 2022 12:00:44 +0000
Message-ID: <178004.rc900051073@nixpkgs.nixlore.dev>
In-Reply-To: <178004.rc899985707@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev> <178004.rc899985707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#discussion_r900051073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -123,6 +123,8 @@ in stdenvNoCC.mkDerivation (args // {
>        trap "rm -rf $src $HOME" EXIT
>        pushd "$src"
>  
> +      rm -r global.json || true

```suggestion
      rm -f global.json
```

also please add a short comment
