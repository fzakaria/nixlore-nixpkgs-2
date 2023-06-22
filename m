From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkminer: init at 2.8
Date: Thu, 22 Jun 2023 08:37:39 +0000
Message-ID: <237680.rc1238197634@nixpkgs.nixlore.dev>
In-Reply-To: <237680.rc1229561285@nixpkgs.nixlore.dev>
References: <237680@nixpkgs.nixlore.dev> <237680.rc1229561285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237680#discussion_r1238197634
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    msbuild /p:Configuration=Release NetworkMiner.sln
> +
> +    runHook postBuild
> +  '';

from what I gathered in the source code, this is is a .NET Framework 4.7 app, so we won't be able to build it with `dotnet build` without heavy patching.

Still, pretty cool that you managed to use `buildDotnetModule` to build this, this will be propably usefull to update some .NET Framework apps in nixpkgs that still use legacy `buildDotnetPackage`
