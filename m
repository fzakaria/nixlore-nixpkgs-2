From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Mon, 04 Jul 2022 11:06:21 +0000
Message-ID: <179187.rc912893144@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r912893144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,72 +1,79 @@
> [...]
> +  ] else [ ];
> +
> +  postConfigure = ''
> +    # Fixes execution of native protoc binaries during build
> +    for binary in $nugetBinariesToPatch; do
> +      path="$HOME/.nuget/packages/$binary"
> +      echo "Patching $path"
> +      ${patchelf}/bin/patchelf --set-interpreter "$(cat $NIX_BINTOOLS/nix-support/dynamic-linker)" $path

```suggestion
      patchelf --set-interpreter "$(cat $NIX_BINTOOLS/nix-support/dynamic-linker)" $path
```
patchelf is in path already.
