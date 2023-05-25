From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildDotnetModule: support ReadyToRun and native binaries inside nuget files
Date: Thu, 25 May 2023 19:37:37 +0000
Message-ID: <233422.rc1205934721@nixpkgs.nixlore.dev>
In-Reply-To: <233422.patch.29e770e0ebd3@nixpkgs.nixlore.dev>
References: <233422@nixpkgs.nixlore.dev> <233422.patch.29e770e0ebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233422#discussion_r1205934721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-configure-hook.sh
> @@ -41,10 +39,33 @@ EOF
> [...]
>          dotnetRestore "$project"
>      done
>  
> +    echo "Fixing up native binaries..."
> +    # Find all native binaries and nuget libraries, and fix them up,
> +    # by setting the proper interpreter and rpath to some commonly used libraries
> +    for binary in $(find "$HOME/.nuget/packages/" -type f -executable); do
> +        if patchelf --print-interpreter "$binary" >/dev/null 2>/dev/null; then

```suggestion
        if patchelf --print-interpreter "$binary" &>/dev/null; then
```
