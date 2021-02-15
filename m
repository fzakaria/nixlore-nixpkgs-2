From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytestCheckHook: improve disabledTestFiles whitespace handling
Date: Mon, 15 Feb 2021 18:08:21 +0000
Message-ID: <113220.rc576358776@nixpkgs.nixlore.dev>
In-Reply-To: <113220.patch.e4a4fc04a503@nixpkgs.nixlore.dev>
References: <113220@nixpkgs.nixlore.dev> <113220.patch.e4a4fc04a503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113220#discussion_r576358776
X-GitHub-Login: rmcgibbo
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

This does not seem like the right way to undo `lib.escapeShellArgs`...
