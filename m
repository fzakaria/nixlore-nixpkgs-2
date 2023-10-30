From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 13:58:16 +0000
Message-ID: <260902.rc1376268163@nixpkgs.nixlore.dev>
In-Reply-To: <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.patch.a0f5d5e500b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376268163
X-GitHub-Login: h7x4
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

Would you mind leaving a small comment here, describing why you chose this particular scheduling class?
