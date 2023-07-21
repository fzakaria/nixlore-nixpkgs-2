From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Fri, 21 Jul 2023 08:07:11 +0000
Message-ID: <232414.rc1270365382@nixpkgs.nixlore.dev>
In-Reply-To: <232414.rc1268076972@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev> <232414.rc1268076972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#discussion_r1270365382
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
> @@ -22,3 +25,20 @@ if [ -z "${dontUsePipInstall-}" ] && [ -z "${installPhase-}" ]; then
>      echo "Using pipInstallPhase"
>      installPhase=pipInstallPhase
>  fi
> +
> +
> +pipAuditTmpdir() {

I was trying to follow the terminology from here because it's mostly extending that safety net: https://github.com/NixOS/nixpkgs/blob/3fa49138c9e24841bc68f73e9fb80998d886abab/pkgs/build-support/setup-hooks/audit-tmpdir.sh#L12

But just tell me what name you prefer, I can change it, no problem.
