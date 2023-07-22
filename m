From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: init at 8.0
Date: Sat, 22 Jul 2023 08:56:17 +0000
Message-ID: <244761.rc1271270762@nixpkgs.nixlore.dev>
In-Reply-To: <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
References: <244761@nixpkgs.nixlore.dev> <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244761#discussion_r1271270762
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.runtime_6_0;
> +
> +  projectFile = "ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj";
> +  nugetDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    description = "Tool for decompiling .NET assemblies and generating portable PDBs";
> +    homepage = "https://github.com/icsharpcode/ILSpy";

```suggestion
    homepage = "https://github.com/icsharpcode/ILSpy";
    changelog = "https://github.com/icsharpcode/ILSpy/releases/tag/${src.rev}";
```

I would be happy to add the `meta.changelog`.
