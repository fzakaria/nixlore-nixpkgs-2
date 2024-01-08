From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:30:43 +0000
Message-ID: <190129.rc1445472996@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1445452706@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1445452706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445472996
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  # https://github.com/NixOS/nixpkgs/issues/38991
> +  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> +  LOCALE_ARCHIVE = lib.optionalString clangStdenv.isLinux
> +      "${glibcLocales}/lib/locale/locale-archive";

It actually fails the build due to something upstream:

```
    /build/source/src/source-build-reference-packages/artifacts/source-build/self/src/eng/SourceBuild.props(20,5): error MSB3073: The command "./build.sh --configuration Release /bl:/build/source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/sourcebuild-dependency-projects.binlog /p:LocalNuGetPackageCacheDirectory=/build/source/artifacts/obj/source-build-reference-package-cache /p:BuildDependencyPackageProjects=true /p:SetUpSourceBuildIntermediateNupkgCache=true /p:DotNetBuildFromSource=true /p:ArcadeInnerBuildFromSource=true /p:MicrosoftNetCoreIlasmPackageRuntimeId=linux-x64" exited with code 1. [/build/source/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.23463.1/tools/Build.proj]
    ##vso[task.logissue type=error;sourcepath=/build/source/src/source-build-reference-packages/artifacts/source-build/self/src/eng/SourceBuild.props;linenumber=20;columnnumber=5;code=MSB3073;]The command "./build.sh --configuration Release /bl:/build/source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/sourcebuild-dependency-projects.binlog /p:LocalNuGetPackageCacheDirectory=/build/source/artifacts/obj/source-build-reference-package-cache /p:BuildDependencyPackageProjects=true /p:SetUpSourceBuildIntermediateNupkgCache=true /p:DotNetBuildFromSource=true /p:ArcadeInnerBuildFromSource=true /p:MicrosoftNetCoreIlasmPackageRuntimeId=linux-x64" exited with code 1.

    Build FAILED.

    /nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/sh : error : setlocale: LC_ALL: cannot change locale (en_US.UTF-8) [/build/source/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.23463.1/tools/Build.proj]
    /nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash : error : setlocale: LC_ALL: cannot change locale (en_US.UTF-8) [/build/source/prereqs/packages/restored/ArcadeBootstrapPackage/microsoft.dotnet.arcade.sdk/8.0.0-beta.23463.1/tools/Build.proj]
```
