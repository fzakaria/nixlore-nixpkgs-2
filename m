From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sat, 06 Aug 2022 17:50:17 +0000
Message-ID: <185430.rc939555914@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc939555595@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc939555595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r939555914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
> @@ -0,0 +1,29 @@
> +# Setup hook for unittest.
> +echo "Sourcing unittest-check-hook"
> +
> +unittestCheckPhase() {
> +    echo "Executing unittestCheckPhase"
> +    runHook preCheck
> +
> +    eval "@pythonCheckInterpreter@ -m unittest discover $unittestFlags"

maybe this https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh#L52-L53 helps you?
