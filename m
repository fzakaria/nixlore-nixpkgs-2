From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elasticmq-server: 0.14.6 -> 1.2.0, add passthru.tests
Date: Fri, 26 Feb 2021 21:47:43 +0000
Message-ID: <97299.rc583936665@nixpkgs.nixlore.dev>
In-Reply-To: <97299.rc583805866@nixpkgs.nixlore.dev>
References: <97299@nixpkgs.nixlore.dev> <97299.rc583805866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97299#discussion_r583936665
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/elasticmq-server-bin/default.nix b/pkgs/servers/elasticmq-server-bin/default.nix
> @@ -1,34 +1,40 @@
> [...]
> +      license = licenses.asl20;
> +      platforms = platforms.unix;
> +      maintainers = with maintainers; [ peterromfeldhk ];
> +    };
> +  };
> +in elasticmq-server.overrideAttrs (_: {
> +  passthru.tests.elasticmqTest = import ./elasticmq-test.nix {
> +    inherit elasticmq-server runCommand python3Packages writeText;

What reference to the `elasticmq-server` package would it use in that case?
