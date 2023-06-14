From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: fix passthru overriding
Date: Wed, 14 Jun 2023 08:29:22 +0000
Message-ID: <237408.rc1229222047@nixpkgs.nixlore.dev>
In-Reply-To: <237408.rc1228664146@nixpkgs.nixlore.dev>
References: <237408@nixpkgs.nixlore.dev> <237408.rc1228664146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237408#discussion_r1229222047
X-GitHub-Login: ShamrockLee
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

Oops! I should have checked that before pushing.
