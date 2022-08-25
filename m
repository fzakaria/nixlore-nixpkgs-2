From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 25 Aug 2022 13:12:39 +0000
Message-ID: <181484.rc954951020@nixpkgs.nixlore.dev>
In-Reply-To: <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r954951020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mlflow.nix b/nixos/tests/mlflow.nix
> @@ -0,0 +1,16 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    with subtest("Web interface gets ready"):
> +        machine.wait_for_unit("mlflow.service")
> +        # Wait until server accepts connections
> +        machine.wait_until_succeeds("curl -fs localhost:5000")
> +  '';

A VM test is a bit overkill here.
