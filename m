From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 27 Apr 2022 16:20:05 +0000
Message-ID: <158486.rc859995024@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc859983306@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc859983306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r859995024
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

On the other hand, I really think that with a NixOS module singularity _must_ know to look in `/run/opengl-driver/lib` (cf. the [proof of concept](https://gist.github.com/SomeoneSerge/cf1210bf2a3eb2d7ad8adb4dac1816e3) again)
