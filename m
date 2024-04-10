From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Wed, 10 Apr 2024 14:59:02 +0000
Message-ID: <223144.rc1559608549@nixpkgs.nixlore.dev>
In-Reply-To: <223144.patch.088ffff4c8aa@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev> <223144.patch.088ffff4c8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#discussion_r1559608549
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -362,6 +362,59 @@ rec {
> [...]
> +      '';
> +    in
> +    writeShellApplication {
> +      inherit name;
> +      inherit runtimeInputs;
> +      inherit checkPhase;
> +      text = builtins.readFile "${argbashedText}";
> +    };

```suggestion
    writeShellApplication (lib.recursiveUpdate args {
      derivationArgs = {
        nativeBuildInputs = derivationArgs.nativeBuildInputs ++ [ argbash ];
        preCheck = ''
          argbash "$target" -o "$target"
        '' + derivationArgs.preCheck or "";
      };
    });
```
