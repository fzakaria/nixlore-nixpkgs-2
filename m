From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nomad: 0.12.9 -> 0.12.10, 1.0.2 -> 1.0.3, drop 0.11
Date: Sat, 06 Feb 2021 23:16:26 +0000
Message-ID: <112233.rc571501909@nixpkgs.nixlore.dev>
In-Reply-To: <112233.patch.1830a06e2c2a@nixpkgs.nixlore.dev>
References: <112233@nixpkgs.nixlore.dev> <112233.patch.1830a06e2c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112233#discussion_r571501909
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6501,16 +6501,13 @@ in
> [...]
>    # with different versions we pin Go for all versions.
> -  nomad_0_11 = callPackage ../applications/networking/cluster/nomad/0.11.nix {
> -    buildGoPackage = buildGo114Package;
> -    inherit (linuxPackages) nvidia_x11;
> -    nvidiaGpuSupport = config.cudaSupport or false;
> -  };
> +  # Upstream partially documents used Go versions here
> +  # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md

Yay! - glad they added this, makes life easier in the future :sweat_smile:
