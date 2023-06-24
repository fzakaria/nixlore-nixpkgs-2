From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:59:40 +0000
Message-ID: <239622.rc1240919028@nixpkgs.nixlore.dev>
In-Reply-To: <239622.patch.afe26f5f1ddb@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.patch.afe26f5f1ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240919028
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -180,9 +186,9 @@ stdenvNoCC.mkDerivation (args // {
> [...]
>            # eval time (i.e. to the file in your local Nixpkgs checkout) rather
>            # than the Nix store path of the path after it's been imported.
> -          if lib.isPath nugetDeps && !lib.hasPrefix "${builtins.storeDir}/" (toString nugetDeps)
> -          then toString nugetDeps
> -          else ''$(mktemp -t "${pname}-deps-XXXXXX.nix")'';
> +          if lib.isPath lockFile && !lib.hasPrefix "${builtins.storeDir}/" (toString lockFile)
> +          then toString lockFile
> +          else builtins.trace "temp ${pname}" ''$(mktemp -t "${pname}-deps-XXXXXX.nix")'';

 Is that builtin.trace supposed to be here?
