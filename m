From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Wed, 14 Jun 2023 10:43:00 +0000
Message-ID: <235874.rc1229396225@nixpkgs.nixlore.dev>
In-Reply-To: <235874.patch.933851135002@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev> <235874.patch.933851135002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#discussion_r1229396225
X-GitHub-Login: roberth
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

```suggestion
  inherit (pkgs.testers) runNixOSTest;
  sampleEvaluation = runNixOSTest {
```

No awkward `callPackage` dependency injection, and this one supports `imports` and any other module syntax. It also pretty much guarantees that the `pkgs` in the nodes is going to be equal to the `pkgs` passed and catches mistaken `nixpkgs.*` definitions.

I guess I'll improve the docs...
