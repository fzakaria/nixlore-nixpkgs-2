From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 01 Oct 2023 15:23:51 +0000
Message-ID: <253004.rc1342150692@nixpkgs.nixlore.dev>
In-Reply-To: <253004.rc1342149236@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.rc1342149236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1342150692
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

Could we just downgrade the sqlalchemy version for schemainspect and import the patch? Because it doesn't seem likely to me that upstream would upgrade any time soon
