From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Thu, 28 Jan 2021 16:32:00 +0000
Message-ID: <109052.rc566234188@nixpkgs.nixlore.dev>
In-Reply-To: <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r566234188
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -175,7 +174,7 @@ let
>    applePackage' = namePath: version: sdkName: sha256: let
>      pname = builtins.head (lib.splitString "/" namePath);
>      appleDerivation = appleDerivation' pname version sdkName sha256;
> -    callPackage = pkgs.newScope (packages // pkgs.darwin // { inherit appleDerivation; });
> +    callPackage = pkgs.newScope (packages // pkgs.darwin // { inherit appleDerivation pname version; });

This change is not part of "darwin.apple-source-releases: drop sdkName in version"
