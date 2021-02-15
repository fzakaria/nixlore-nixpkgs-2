From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytestCheckHook: improve disabledTestFiles whitespace handling
Date: Mon, 15 Feb 2021 18:45:49 +0000
Message-ID: <113220.rc576373143@nixpkgs.nixlore.dev>
In-Reply-To: <113220.rc576358776@nixpkgs.nixlore.dev>
References: <113220@nixpkgs.nixlore.dev> <113220.rc576358776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113220#discussion_r576373143
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -37,7 +39,9 @@ function pytestCheckPhase() {
>          disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
>        args+=" -k \""$disabledTestsString"\""
>      fi
> -    for file in ${disabledTestFiles[@]}; do
> +
> +    eval "__internalDisabledTestFilesArray=($disabledTestFiles)"

I think this is about right. At least I do not know a better method.

Only, it should be done where `declare -ar disabledTestFiles`. That way, I would expect the variable to be converted immediately and transparently for the rest of the script and hooks. (Though I am not sure what happens if the hook gets called multiple times, if that can happen.)

And is it really necessary to use a different variable name. If yes, you would go the other way around, setting `__internalDisabledTestFilesArray` in the `buildPythonPackage` and use `disabledTestFiles` in the scripts as an array.
