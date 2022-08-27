From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Sat, 27 Aug 2022 09:33:16 +0000
Message-ID: <181484.rc956561741@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954951020@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954951020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r956561741
X-GitHub-Login: Lucus16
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

I see no other way to have CI check the service still works. I would really like to have that checked. I also feel a VM test of about 15s is pretty cheap compared to most package builds.
