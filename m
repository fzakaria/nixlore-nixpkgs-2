From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:56:46 +0000
Message-ID: <102949.rc518249599@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.e2017f4a26dc@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.e2017f4a26dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518249599
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -35,6 +53,33 @@ patchPythonScript() {
> [...]
> +    fi
> +
> +    # Add any additional arguments provided by makeWrapperArgs
> +    # argument to buildPythonPackage.
> +    # We need to support both the case when makeWrapperArgs
> +    # is an array and a IFS-separated string.
> +    # TODO: remove the string branch when __structuredAttrs are used.
> +    if [[ "${makeWrapperArgs+defined}" == "defined" && "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then

`makeWrapperArgs` would disappear, because we will have the `appsWrapperArgs`.

There is some code here for backwards-compatibiltiy as well that will be removed.
