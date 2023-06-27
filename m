From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Tue, 27 Jun 2023 12:17:08 +0000
Message-ID: <181484.rc1243638536@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954951020@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954951020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1243638536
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

Probably, but I wouldn't know what as I personally don't use it. I'm just trying to make it available to those who do. I usually figure when I run into a failure I'll add a test for it if I can. It's hard for me to predict how the service might fail, but I have seen the package work but the service fail before, which is why I want this basic test.
