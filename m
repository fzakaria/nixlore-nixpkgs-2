From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Thu, 25 Sep 2025 15:24:00 +0000
Message-ID: <170443.rc2379538441@nixpkgs.nixlore.dev>
In-Reply-To: <170443.rc2373544246@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev> <170443.rc2373544246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#discussion_r2379538441
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue5/unwrapped.nix b/pkgs/games/ue5/unwrapped.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pname = "ue5-unwrapped";
> +  version = "5.0.1";
> +
> +  sourceRoot = "UnrealEngine-${version}-release";
> +
> +  src = requireFile {
> +    name = "${sourceRoot}.zip";
> +    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";

I don't have much time either, but here is my branch: https://github.com/DerDennisOP/nixpkgs/tree/unreal-engine

Currently I'm stuck at following error:
```
unreal-engine_5-ubt> Executing dotnetConfigureHook
unreal-engine_5-ubt>   Determining projects to restore...
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.Oodle/EpicGames.Oodle.csproj (in 147 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.UBA/EpicGames.UBA.csproj (in 302 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.OIDC/EpicGames.OIDC.csproj (in 316 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.Core/EpicGames.Core.csproj (in 335 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.IoHash/EpicGames.IoHash.csproj (in 344 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.Serialization/EpicGames.Serialization.csproj (in 345 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.MsBuild/EpicGames.MsBuild.csproj (in 349 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.Build/EpicGames.Build.csproj (in 359 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.UHT/EpicGames.UHT.csproj (in 362 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/EpicGames.Horde/EpicGames.Horde.csproj (in 386 ms).
unreal-engine_5-ubt>   Restored /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj (in 795 ms).
unreal-engine_5-ubt> Finished dotnetConfigureHook
unreal-engine_5-ubt> Running phase: buildPhase
unreal-engine_5-ubt> Executing dotnetBuildHook
unreal-engine_5-ubt> /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj(2,3): error MSB4019: The imported project "/build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/UnrealEngine.csproj.props" was not found. Confirm that the expression in the Import declaration "../Shared/UnrealEngine.csproj.props" is correct, and that the file exists on disk.
unreal-engine_5-ubt>
unreal-engine_5-ubt> Build FAILED.
unreal-engine_5-ubt>
unreal-engine_5-ubt> /build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/UnrealBuildTool/UnrealBuildTool.csproj(2,3): error MSB4019: The imported project "/build/UnrealEngine-5.7.0-preview-1/Engine/Source/Programs/Shared/UnrealEngine.csproj.props" was not found. Confirm that the expression in the Import declaration "../Shared/UnrealEngine.csproj.props" is correct, and that the file exists on disk.
unreal-engine_5-ubt>     0 Warning(s)
unreal-engine_5-ubt>     1 Error(s)
unreal-engine_5-ubt>
unreal-engine_5-ubt> Time Elapsed 00:00:00.16
```
