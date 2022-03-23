From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 15:24:37 +0000
Message-ID: <164646.rc833400079@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833400079
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -140,148 +166,150 @@ buildStdenv.mkDerivation ({
> [...]
> +    export MOZ_NOSPAM=1
> +
>      # Set consistent remoting name to ensure wmclass matches with desktop file
>      export MOZ_APP_REMOTINGNAME="${binaryName}"
>  
> -  '' + (lib.optionalString (lib.versionAtLeast version "95.0") ''
> +    # Use our own python
> +    export MACH_USE_SYSTEM_PYTHON=1

Environment variables with constant values can be written in Nix expression. Thus they would be set at the beginning of the build.

```
    MOZ_NOSPAM = 1;
    MOZ_APP_REMOTINGNAME = binaryName;
    MACH_USE_SYSTEM_PYTHON = 1;
```
