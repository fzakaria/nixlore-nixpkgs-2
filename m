From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Wed, 16 Nov 2022 13:58:10 +0000
Message-ID: <200757.rc1024032818@nixpkgs.nixlore.dev>
In-Reply-To: <200757.rc1023780354@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.rc1023780354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1024032818
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-impure-test.nix b/pkgs/build-support/make-impure-test.nix
> @@ -0,0 +1,96 @@
> [...]
> +  );
> +
> +  runScript = writeShellScript "run-script-${name}" ''
> +    set -euo pipefail
> +
> +    ${prepareRunCommands}
> +
> +    /run/wrappers/bin/sudo nix-build --option extra-sandbox-paths '${sandboxPathsList}' ${lib.escapeShellArgs nixFlags} -A ${testPath} "$@"

Checking for user and group membership seems quite complicated to me as we need to parse and check it in bash.
