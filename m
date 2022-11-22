From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Tue, 22 Nov 2022 15:42:39 +0000
Message-ID: <200757.rc1029502046@nixpkgs.nixlore.dev>
In-Reply-To: <200757.rc1023780354@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.rc1023780354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1029502046
X-GitHub-Login: Madouura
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

IIRC the user needs to be in the ``video`` and/or ``render`` groups too, if the user isn't already root.
This may not necessarily apply to this PR though now that I think about it.
If this were say like the rocPRIM tests then it would be required though.
I think we do need to add an option to check if the user is in a certain group.
