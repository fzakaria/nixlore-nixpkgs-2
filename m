From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchance: Fix issues with qt not being patched
Date: Fri, 09 Jun 2023 17:38:22 +0000
Message-ID: <236767.rc1224582773@nixpkgs.nixlore.dev>
In-Reply-To: <236767.rc1223805443@nixpkgs.nixlore.dev>
References: <236767@nixpkgs.nixlore.dev> <236767.rc1223805443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236767#discussion_r1224582773
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11200,9 +11200,7 @@ with pkgs;
>  
>    patchage = callPackage ../applications/audio/patchage { };
>  
> -  patchance = python3Packages.callPackage ../applications/audio/patchance {
> -    inherit (qt5) qttools;
> -  };
> +  patchance = python3Packages.callPackage ../applications/audio/patchance { };

I'm inclined to leave this the way it is, but I'm curious, what is your reason for wanting to put this in `all-packages.nix`? Wouldn't it be best to keep it in the main package file so everything is consolidated in one place? I'm interested because I've seen it done both ways and there doesn't seem to be a "best practice" for it.
