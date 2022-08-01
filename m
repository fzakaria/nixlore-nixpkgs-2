From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: leave runner names as is
Date: Mon, 01 Aug 2022 11:24:38 +0000
Message-ID: <183667.rc934421126@nixpkgs.nixlore.dev>
In-Reply-To: <183667.patch.fe1c41f096ab@nixpkgs.nixlore.dev>
References: <183667@nixpkgs.nixlore.dev> <183667.patch.fe1c41f096ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183667#discussion_r934421126
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -35,12 +99,20 @@ let
> [...]
> +      CURRENT_SERVICES=$(cat $REGISTERED_STATE_FILE || true)
> +      DESIRED_SERVICES=$(echo ${escapeShellArg (concatStringsSep "\n" hashedServices)})
>        REGISTERED_SERVICES=$(gitlab-runner list 2>&1 | grep 'Executor' | awk '{ print $1 }')
> 
>        # difference between current and desired state
> -      NEW_SERVICES=$(grep -vxF -f <(echo "$REGISTERED_SERVICES") <(echo "$NEEDED_SERVICES") || true)
> -      OLD_SERVICES=$(grep -vxF -f <(echo "$NEEDED_SERVICES") <(echo "$REGISTERED_SERVICES") || true)
> +      NEW_SERVICES=$(${getRunnerServices} register --current "$CURRENT_SERVICES" --desired "$DESIRED_SERVICES" --registered "$REGISTERED_SERVICES")

I find the semantic awkward, it's the same call to register than for unregister and we still have a shell script that calls gitlab-runner unregister, what's the point of calling `${getRunnerServices} unregister` then ?
