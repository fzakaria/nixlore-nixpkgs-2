From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] BeatSaberModManager: init at 0.0.2
Date: Tue, 18 Oct 2022 21:02:23 +0000
Message-ID: <196648.rc998709996@nixpkgs.nixlore.dev>
In-Reply-To: <196648.patch.8d9532935c5a@nixpkgs.nixlore.dev>
References: <196648@nixpkgs.nixlore.dev> <196648.patch.8d9532935c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196648#discussion_r998709996
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nugetDeps = ./deps.nix;
> +
> +  dotnetInstallFlags = [
> +    # FIXME It doesn't like that for some reason beyond my ability to package dotnet
> +    "-p:PublishSingleFile=false"
> +  ];

Specifically, it fails with

```
Executing dotnetInstallHook
MSBuild version 17.3.1+2badb37d1 for .NET
  IPA-lib -> /nix/store/hsx50dc5yly2bqinqcdr9sz6xs9zfawc-BeatSaberModManager-0.0.2/lib/BeatSaberModManager/
/nix/store/a5x48hb982y79kkh39n8wh16b62vi1iz-dotnet-sdk-6.0.401/sdk/6.0.401/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(102,5): error NETSDK1097: It is not supported to publish an application to a single-file without specifying a RuntimeIdentifier. You must either specify a RuntimeIdentifier or set PublishSingleFile to false. [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
```

If anyone more knowledgable in dotnet knows how to fix this without disabling single-file, let me know.
