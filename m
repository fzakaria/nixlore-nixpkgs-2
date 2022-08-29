From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: cleanup
Date: Mon, 29 Aug 2022 11:25:18 +0000
Message-ID: <187653.rc957202588@nixpkgs.nixlore.dev>
In-Reply-To: <187653.patch.c73d086a49f5@nixpkgs.nixlore.dev>
References: <187653@nixpkgs.nixlore.dev> <187653.patch.c73d086a49f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187653#discussion_r957202588
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -80,7 +80,11 @@ in buildFHSUserEnv rec {
>      ln --symbolic --relative --target-directory ./bin $EXECUTABLES
>    '';
>  
> +  # LD_PRELOAD fixes issues that cause memory corruption and crashes in certain containerized environments

Can we be a bit more specific about what environments cause crashes? So that anybody updating this package can test whether the issue still exists in later versions.

From the forum post, it looks like WSL2?
