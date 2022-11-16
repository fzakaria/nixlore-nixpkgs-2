From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Wed, 16 Nov 2022 10:10:11 +0000
Message-ID: <200757.rc1023789908@nixpkgs.nixlore.dev>
In-Reply-To: <200757.rc1023780354@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev> <200757.rc1023780354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1023789908
X-GitHub-Login: Mic92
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

Something like that might work:

```
$ nix show-config | grep 'trusted-users ='
trusted-users = joerg root nix
```
