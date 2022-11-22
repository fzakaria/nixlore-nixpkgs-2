From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Tue, 22 Nov 2022 15:52:35 +0000
Message-ID: <200757.rc1029516645@nixpkgs.nixlore.dev>
In-Reply-To: <200757.rc1023780354@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.rc1023780354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1029516645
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

I think the video/render group does not apply to the tests because they run inside the sandbox without groups anyway.

The group is needed outside the sandbox to access `/dev/dri/card0` (`/dev/dri/renderD128` is world writable). To make `/dev/dri/card0` accessible inside the sandbox, the amdvlk test chmods it to be world-writable as well (and reverts that change afterwards).
