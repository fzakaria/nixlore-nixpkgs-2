From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Thu, 15 Jun 2023 05:57:34 +0000
Message-ID: <235874.rc1230471052@nixpkgs.nixlore.dev>
In-Reply-To: <235874.rc1229396225@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev> <235874.rc1229396225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#discussion_r1230471052
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/lib-extend.nix b/nixos/tests/nixos-test-driver/lib-extend.nix
> @@ -0,0 +1,27 @@
> [...]
> +        lib = old.lib.extend (self: super: {
> +          sorry_dave = "sorry dave";
> +        });
> +      })
> +    ];
> +  };
> +  inherit (pkgs.testers) nixosTest;
> +  sampleEvaluation = nixosTest {

well found the same bug in `runNixOSTest` then :D
