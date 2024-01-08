From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:39:34 +0000
Message-ID: <190129.rc1445478724@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc1445456205@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc1445456205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445478724
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/stage0.nix b/pkgs/development/compilers/dotnet/sdk/stage0.nix
> @@ -0,0 +1,104 @@
> [...]
> +        drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
> +      in
> +        writeShellScript "fetch-dotnet-sdk-deps" ''
> +          set -euo pipefail
> +          export PATH="${with pkgsBuildHost; lib.makeBinPath [ nix ]}":$PATH
> +
> +          # this needs > 16G
> +          export TMPDIR=/var/tmp

The common fetch-deps uses:

```
        if [[ ''${TMPDIR:-} == /run/user/* ]]; then
           # /run/user is usually a tmpfs in RAM, which may be too small
           # to store all downloaded dotnet packages
           unset TMPDIR
        fi
```

I find that very hacky too.  I think I'd prefer if `fetch-deps` users just had to set TMPDIR to something large.
