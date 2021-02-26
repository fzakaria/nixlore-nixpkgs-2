From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elasticmq-server: 0.14.6 -> 1.2.0, add passthru.tests
Date: Fri, 26 Feb 2021 17:38:13 +0000
Message-ID: <97299.rc583805866@nixpkgs.nixlore.dev>
In-Reply-To: <97299.patch.0fec93a3a55b@nixpkgs.nixlore.dev>
References: <97299@nixpkgs.nixlore.dev> <97299.patch.0fec93a3a55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97299#discussion_r583805866
X-GitHub-Login: doronbehar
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

Why not add it as is, without the whole `let in` thing?
