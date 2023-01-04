From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 04 Jan 2023 12:12:17 +0000
Message-ID: <158486.rc1061419682@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859983306@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859983306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1061419682
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,66 @@
> [...]
> +    };
>    };
> 
>    config = mkIf cfg.enable {
> -      environment.systemPackages = [ singularity ];
> -      security.wrappers.singularity-suid =
> -      { setuid = true;
> +    programs.singularity.packageOverriden = (cfg.package.override {

> Does this implementation breaks when `/run/opengl-driver/lib` doesn't exist?

Hi. It shouldn't, but also the path exists on NixOS as long as `hardware.opengl.enable = true`
