From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Mon, 04 Jul 2022 11:05:54 +0000
Message-ID: <179187.rc912892849@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r912892849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,72 +1,79 @@
> [...]
> -    nuget sources Disable -Name "nuget.org"
> -    # add all dependencies to a source called 'nixos'
> -    for package in ${toString deps}; do
> -      nuget add $package -Source nixos
> +  nugetBinariesToPatch = if stdenv.isLinux then [
> +    "grpc.tools/2.39.1/tools/linux_x64/protoc"
> +    "grpc.tools/2.39.1/tools/linux_x64/grpc_csharp_plugin"
> +  ] else [ ];

```suggestion
  nugetBinariesToPatch = lib.optionals stdenv.isLinux [
    "grpc.tools/2.39.1/tools/linux_x64/protoc"
    "grpc.tools/2.39.1/tools/linux_x64/grpc_csharp_plugin"
  ];
```
