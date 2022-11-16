From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Wed, 16 Nov 2022 12:49:07 +0000
Message-ID: <193679.rc1023951776@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1015944772@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1015944772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1023951776
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,278 @@
> [...]
> +
> +        StateDirectory = "nwaku";
> +        RuntimeDirectory = "nwaku";
> +        WorkingDirectory = cfg.dbPath;
> +        Restart = "always";
> +
> +        ExecStart = concatStringsSep " \\\n  " ([
> +          "${cfg.package}/bin/wakunode2"

I think so, since the flags are specific to just that service, and it's the only one that people might want to run. The package has those as options purely because it was simple to do that.
