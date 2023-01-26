From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Thu, 26 Jan 2023 05:18:48 +0000
Message-ID: <210067.c1404575394@nixpkgs.nixlore.dev>
In-Reply-To: <210067@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#issuecomment-1404575394
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual difference between the two platform-specific patches is minor:
```diff
124c124,126
< @@ -588,7 +590,7 @@ class CachedArtifacts implements Artifacts {
---
> @@ -586,14 +588,10 @@ class CachedArtifacts implements Artifacts {
>          // For script snapshots any gen_snapshot binary will do. Returning gen_snapshot for
>          // android_arm in profile mode because it is available on all supported host platforms.
126,127c128,129
<        case Artifact.frontendServerSnapshotForEngineDartSdk:
<          return _fileSystem.path.join(
---
> -      case Artifact.frontendServerSnapshotForEngineDartSdk:
> -        return _fileSystem.path.join(
129,131c131,132
< +          _dartSdkPath(_fileSystem), 'bin', 'snapshots',
<            _artifactToFileName(artifact),
<          );
---
> -          _artifactToFileName(artifact),
> -        );
133c134,140
< @@ -776,7 +778,7 @@ class CachedLocalEngineArtifacts implements LocalEngineArtifacts {
---
>        case Artifact.vmSnapshotData:
>        case Artifact.isolateSnapshotData:
> +      case Artifact.frontendServerSnapshotForEngineDartSdk:
>        case Artifact.icuData:
>          final String engineArtifactsPath = _cache.getArtifactDirectory('engine').path;
>          final String platformDirName = _enginePlatformDirectoryName(platform);
> @@ -776,7 +774,7 @@ class CachedLocalEngineArtifacts implements LocalEngineArtifacts {
```
So not unifying them is a blocker for me.
