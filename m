From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 16:08:58 +0000
Message-ID: <260902.rc1376475904@nixpkgs.nixlore.dev>
In-Reply-To: <260902.rc1376268163@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.rc1376268163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376475904
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
> @@ -0,0 +1,32 @@
> [...]
> +      description = "preload daemon";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        EnvironmentFile = "${preload}/etc/conf.d/preload";
> +        ExecStart = "${getExe preload} --foreground $PRELOAD_OPTS";
> +        Type = "simple";
> +        IOSchedulingClass = 3;

Ok I will make a comment. The reason is that `IOSchedulingClass = 3;` causes preload to only execute if the cpu has nothing to do. This is needed because well the idea of preload is loading data into memory during the free time of the cpu to speed up things a bit.
