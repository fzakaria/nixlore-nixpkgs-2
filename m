From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Mon, 02 Oct 2023 06:45:16 +0000
Message-ID: <253004.rc1342326595@nixpkgs.nixlore.dev>
In-Reply-To: <253004.rc1342149236@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.rc1342149236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1342326595
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export PGUSER="nixbld";
> +    export postgresqlEnableTCP=1;
> +  '';
> +  disabledTests = [
> +    # These all fail with "List argument must consist only of tuples or dictionaries":

Is there a way to use the version number specified in their `pyproject.toml`? (There is none, but that could be changed via a pr)
