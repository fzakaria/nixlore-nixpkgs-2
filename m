From: "ilmotta" <ilmotta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 07 Nov 2022 21:57:46 +0000
Message-ID: <193679.rc1015939398@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1015939398
X-GitHub-Login: ilmotta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,278 @@
> [...]
> +        NoNewPrivileges = "true";
> +        PrivateDevices = "true";
> +        MemoryDenyWriteExecute = "true";
> +
> +        StateDirectory = "nwaku";
> +        RuntimeDirectory = "nwaku";
> +        WorkingDirectory = cfg.dbPath;
> +        Restart = "always";

Have you considered limiting the restart rate, or do you think it's fine to (potentially) restart nwaku every 100ms (the default `RestartSec`)?
