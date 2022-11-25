From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roslyn: 3.10.0-1.21102.26 -> 4.2.0
Date: Fri, 25 Nov 2022 16:53:30 +0000
Message-ID: <202765.rc1032603391@nixpkgs.nixlore.dev>
In-Reply-To: <202765.patch.96cc5f97c759@nixpkgs.nixlore.dev>
References: <202765@nixpkgs.nixlore.dev> <202765.patch.96cc5f97c759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202765#discussion_r1032603391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix
> @@ -94,20 +44,22 @@ in stdenv.mkDerivation rec {
> [...]
> +    makeWrapper ${mono}/bin/mono $out/bin/vbc \
> +      --add-flags "$pkg/tasks/net472/vbc.exe"
>    '';
>  
>    meta = with lib; {
> +    mainProgram = "csc";
>      description = ".NET C# and Visual Basic compiler";
>      homepage = "https://github.com/dotnet/roslyn";

```suggestion
    description = ".NET C# and Visual Basic compiler";
    homepage = "https://github.com/dotnet/roslyn";
    mainProgram = "csc";
```
description is always kinda first
