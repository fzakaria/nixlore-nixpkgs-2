From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Mon, 30 Oct 2023 16:15:18 +0000
Message-ID: <260902.rc1376485004@nixpkgs.nixlore.dev>
In-Reply-To: <260902.rc1376257883@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.rc1376257883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1376485004
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/preload.nix b/nixos/modules/services/misc/preload.nix
> @@ -0,0 +1,32 @@
> [...]
> +        EnvironmentFile = "${preload}/etc/conf.d/preload";
> +        ExecStart = "${getExe preload} --foreground $PRELOAD_OPTS";
> +        Type = "simple";
> +        IOSchedulingClass = 3;
> +        StateDirectory = "preload";
> +        StateDirectoryMode = "0750";
> +        LogsDirectory = "preload";
> +        LogsDirectoryMode = "0750";

Whops that was my fault. preload can be executed as non root user, however there shouldn't be more than one service running at the same time. Also I forgot that preload has a log file in th /var/log dir not a LogDirectory.
