From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:35:28 +0000
Message-ID: <124002.rc780750454@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780750454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -50,25 +50,25 @@ function pytestCheckPhase() {
> [...]
>  }
>  
> -if [ -z "${dontUsePytestCheck-}" ] && [ -z "${installCheckPhase-}" ]; then
> -    echo "Using pytestCheckPhase"
> -    preDistPhases+=" pytestCheckPhase"
> +# because pytestCheckHook has replaced setuptoolsCheckHook,
> +# the hook must still be executed even if dontUsePytestCheck is set,
> +# as long as dontUseSetuptoolsCheck is not set

if we do actually remove the hook, then I think we should stop listening to `dontUseSetuptoolsCheck` as well.
