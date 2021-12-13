From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 13:56:43 +0000
Message-ID: <150066.rc767779254@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767779254
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -167,7 +181,15 @@ let
>            "''${dotnetInstallFlags[@]}"  \
>            "''${dotnetFlags[@]}"
>        done
> -    '' + (if executables != null then ''
> +    '' + (if packNupkg == true then ''
> +      for project in ''${projectFile[@]}; do
> +        dotnet pack "$project" \

This should include flags from `dotnetFlags`, and also have it's own flags array. Something like `dotnetPackFlags`.
```suggestion
        dotnet pack "$project" \
          ...
          "''${dotnetPackFlags[@]}" \
          "''${dotnetFlags[@]}"
```

Also, do the `-p:ContinuousIntegrationBuild=true` and `-p:Deterministic=true` affect this? According to the documentation, it does seem to accept MSBuild properties.
