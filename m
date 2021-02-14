From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 21:06:57 +0000
Message-ID: <113153.rc575864580@nixpkgs.nixlore.dev>
In-Reply-To: <113153.patch.59d5856f1557@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev> <113153.patch.59d5856f1557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#discussion_r575864580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -37,6 +37,7 @@ function pytestCheckPhase() {
>          disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
>        args+=" -k \""$disabledTestsString"\""
>      fi
> +    disabledTestFiles=($disabledTestFiles)

I think we need to add a comment here explaining the situation.
