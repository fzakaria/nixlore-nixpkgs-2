From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 22:24:51 +0000
Message-ID: <157626.rc804178628@nixpkgs.nixlore.dev>
In-Reply-To: <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev> <157626.patch.7f94906083b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#discussion_r804178628
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nugetDeps = ./nuget.nix;
> +  projectFile = "Src/CommandLine/CommandLine.csproj";
> +
> +  postInstall = ''
> +    makeWrapper ${dotnetCorePackages.sdk_5_0}/bin/dotnet $out/bin/formula \
> +      --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
> +      --set PATH ${dotnetCorePackages.sdk_5_0}/bin \
> +      --prefix LD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/ubuntu-x64/native \

This isn't required as far as I can tell, it seems to figure out the path by itself on linux.
```suggestion
```
