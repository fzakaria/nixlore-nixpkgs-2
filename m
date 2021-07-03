From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coturn: Support secrets file for configuring the static-auth-secret
Date: Sat, 03 Jul 2021 07:11:33 +0000
Message-ID: <129059.rc663329620@nixpkgs.nixlore.dev>
In-Reply-To: <129059.rc663329214@nixpkgs.nixlore.dev>
References: <129059@nixpkgs.nixlore.dev> <129059.rc663329214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129059#discussion_r663329620
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -293,42 +301,65 @@ in {
> [...]
> +        };
> +      };
> +    systemd.tmpfiles.rules = [
> +      "d  /run/coturn 0700 turnserver turnserver - -"
> +    ];
> +  }]));
> +
> +  passthru.tests.coturn = nixosTests.coturn;

I see. Thank you.
