From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Sun, 04 Sep 2022 11:22:44 +0000
Message-ID: <188655.rc962296447@nixpkgs.nixlore.dev>
In-Reply-To: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev> <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#discussion_r962296447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +          AppKit
> +        ] ++ (lib.optionals stdenv.isAarch64 [ System ])))
> +          ++ (lib.optionals installProver [
> +          z3
> +          icu
> +          boogie
> +          dotnet-sdk
> +        ]);

```suggestion
        ] ++ lib.optionals stdenv.isAarch64 [ System ])
          ++ lib.optionals installProver [
          z3
          icu
          boogie
          dotnet-sdk
        ];
```
