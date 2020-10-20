From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Tue, 20 Oct 2020 13:49:04 +0000
Message-ID: <101142.rc508519978@nixpkgs.nixlore.dev>
In-Reply-To: <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r508519978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -215,8 +217,24 @@ autoPatchelf() {
> [...]
> +    # fail if any dependencies were not found and
> +    # autoPatchelfIgnoreMissingDeps is not set
> +    local depsMissing=0
> +    for failedDep in "${!autoPatchelfFailedDeps[@]}"; do
> +      echo "autoPatchelfHook could not satisfy dependency $failedDep"
> +      depsMissing=1
> +    done
> +    if [ $depsMissing == 1 -a -z "$autoPatchelfIgnoreMissingDeps" ]; then

```suggestion
    if [[ $depsMissing == 1 && -z "$autoPatchelfIgnoreMissingDeps" ]]; then
```
