From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin{,-web}: 10.7.7 -> 10.8.0
Date: Sun, 19 Jun 2022 19:58:37 +0000
Message-ID: <144082.c1159801233@nixpkgs.nixlore.dev>
In-Reply-To: <144082@nixpkgs.nixlore.dev>
References: <144082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144082#issuecomment-1159801233
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to use the new version on NixOS 22.05 stable channel.

I tried to reference the unstable package in the Jellyfin module but it fails with following error:

```
[...]
unpacking sources
unpacking source archive /nix/store/95dhgdvzqfbqhzs05nzy061skg4dnqi8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/jay0cxwr28rvdr66s654hz01pj0fccri-disable-warnings.patch
patching file jellyfin.ruleset
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/Jellyfin.Server.Implementations/Jellyfin.Server.Implementations.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
/build/source/Jellyfin.Server.Implementations/Jellyfin.Server.Implementations.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
  Failed to restore /build/source/Jellyfin.Server.Implementations/Jellyfin.Server.Implementations.csproj (in 39.35 sec).
/build/source/Jellyfin.Networking/Jellyfin.Networking.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
/build/source/Jellyfin.Networking/Jellyfin.Networking.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
  Failed to restore /build/source/Jellyfin.Networking/Jellyfin.Networking.csproj (in 247 ms).
/build/source/Jellyfin.Drawing.Skia/Jellyfin.Drawing.Skia.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
/build/source/Jellyfin.Drawing.Skia/Jellyfin.Drawing.Skia.csproj : error NU1101: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
  Failed to restore /build/source/Jellyfin.Drawing.Skia/Jellyfin.Drawing.Skia.csproj (in 9.36 sec).
/build/source/Jellyfin.Data/Jellyfin.Data.csproj : error NU1101: Unable to find package Microsoft.NETCore.App.Runtime.linux-arm64. No packages exist with this id in source(s): /nix/store/nind5k8myw2v741skx8xay2k6lxr1i67-jellyfin-10.8.0-nuget-source/lib [/build/source/Jellyfin.Server/Jellyfin.Server.csproj]
[...]
```
