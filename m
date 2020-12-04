From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Fri, 04 Dec 2020 03:49:17 +0000
Message-ID: <102306.rc535815630@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.49536da5ef0d@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.49536da5ef0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r535815630
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -107,8 +107,8 @@ let
>          fi
>  
>          local tbd_source=${darwin-stubs}/System/Library/Frameworks/$nested_path/Versions/$current
> -        if [ "${name}" != "Kernel" ]; then
> -          # The Kernel.framework has headers but no actual library component.
> +        # Skip frameworks which have no generated tbd file.
> +        if stat --printf="" "$tbd_source/*.tbd" 2>/dev/null; then

The `stat` call doesn't look like it will glob, so this is effectively removing tbd files from frameworks and removing Big Sur support.

```
$ ls *.nix
default.nix flake.nix

$ stat --printf="" "*.nix"
stat: cannot stat '*.nix': No such file or directory
```

The tbd file should be at `$(nix-build -A darwin.apple_sdk.frameworks.Foundation)/Library/Frameworks/Foundation.framework/Foundation.tbd`, but it doesn't exist on this branch.
