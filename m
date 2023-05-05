From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNugetSource: remove mono from build closure
Date: Fri, 05 May 2023 18:10:53 +0000
Message-ID: <229851.rc1186375969@nixpkgs.nixlore.dev>
In-Reply-To: <229851.patch.d347b0400c3e@nixpkgs.nixlore.dev>
References: <229851@nixpkgs.nixlore.dev> <229851.patch.d347b0400c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229851#discussion_r1186375969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
> @@ -10,21 +10,21 @@ let
>      inherit name;
>  
>      meta.description = description;
> -    nativeBuildInputs = [ dotnetPackages.Nuget xml2 ];
> +    nativeBuildInputs = [ python3.pythonForBuild ];

```suggestion
    nativeBuildInputs = [ python3 ];
```
isn't this already choosing the right one?
