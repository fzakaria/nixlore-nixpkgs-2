From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 13:50:24 +0000
Message-ID: <114024.rc581049605@nixpkgs.nixlore.dev>
In-Reply-To: <114024.patch.548d50d6952d@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.patch.548d50d6952d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581049605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -49,6 +49,11 @@ let
>      [ (toString gcc.cc.lib)
>      ];
>  
> +  ldconfig = writeScriptBin "ldconfig" ''
> +    #!${pkgs.stdenv.shell}

`writeShellScriptBin`
