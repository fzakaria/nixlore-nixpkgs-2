From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: add shell completions
Date: Sun, 13 Aug 2023 16:15:49 +0000
Message-ID: <248916.rc1292819266@nixpkgs.nixlore.dev>
In-Reply-To: <248916.rc1292812877@nixpkgs.nixlore.dev>
References: <248916@nixpkgs.nixlore.dev> <248916.rc1292812877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248916#discussion_r1292819266
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -22,6 +25,14 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ ruamel-yaml xmltodict pygments ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''

This is to support cross-compilation. I have found this pattern, for example, in `hugo` https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/hugo/default.nix#L28 .
