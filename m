From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: fix passthru overriding
Date: Tue, 13 Jun 2023 20:31:03 +0000
Message-ID: <237408.rc1228664146@nixpkgs.nixlore.dev>
In-Reply-To: <237408.patch.138565e8df3f@nixpkgs.nixlore.dev>
References: <237408@nixpkgs.nixlore.dev> <237408.patch.138565e8df3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237408#discussion_r1228664146
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
> @@ -39,12 +39,16 @@ let
> [...]
>    # not work at all due to the unexpected version overrides
>    # here.
> -  passthru.pythonPackages = python.pkgs;
> +  passthru = (previousAttrs.passthru or { }) // {
> +    pythonPackages = python.pkgs;
> +  };
> +    pythonPackages = python.pkgs;
> +  };

Looks like this got duplicated (could have been a bad code suggestion on my part, sorry!)
