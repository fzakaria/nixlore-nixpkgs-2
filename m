From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depotdownloader: unbreak on aarch64-darwin
Date: Sat, 08 Apr 2023 22:53:51 +0000
Message-ID: <225323.c1500992671@nixpkgs.nixlore.dev>
In-Reply-To: <225323@nixpkgs.nixlore.dev>
References: <225323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225323#issuecomment-1500992671
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not build on my machine from running `nix build github:ylh/nixpkgs/patch-depotdownloader-darwin#depotdownloader`

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ms6gnq5l6987viy8g6yp7dzgjdlpfj0q-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Executing dotnetConfigureHook
Could not load ICU data. UErrorCode: 2
/nix/store/n00clnflg1i32jgmq5flch37qc157my7-dotnet-configure-hook/nix-support/setup-hook: line 16:  2042 Abort trap: 6           env dotnet restore ${project-} -p:ContinuousIntegrationBuild=true -p:Deterministic=true --runtime "osx-arm64" --source "/nix/store/7cvv50dl6s7vh6qhyxy7fhi8wgca2w1m-depotdownloader-2.4.7-nuget-source/lib" ${parallelFlag-} ${dotnetRestoreFlags[@]} ${dotnetFlags[@]}
```
