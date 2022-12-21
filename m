From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 21 Dec 2022 18:12:25 +0000
Message-ID: <205526.rc1054689612@nixpkgs.nixlore.dev>
In-Reply-To: <205526.rc1050174497@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev> <205526.rc1050174497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#discussion_r1054689612
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -153,18 +157,21 @@ with lib;
> [...]
> -        setupRuntimeDir = writeScript "setup-runtime-dirs" ''
> +        setupWorkDir = writeScript "setup-work-dirs" ''
> +          # Cleanup previous service
> +          rm -rf "$WORK_DIRECTORY/*"
> +
>            # Link _diag dir
> -          ln -s "$LOGS_DIRECTORY" "$RUNTIME_DIRECTORY/_diag"
> +          ln -sf "$LOGS_DIRECTORY" "$WORK_DIRECTORY/_diag"

good catch!
