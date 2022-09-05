From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:40:29 +0000
Message-ID: <189539.rc963088054@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963088054
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +    local cacheLockfile="$npmDeps/package-lock.json"
> +    local srcLockfile="$PWD/package-lock.json"
> +
> +    echo "Validating consistency between $srcLockfile and $cacheLockfile"
> +
> +    if ! @diff@ "$srcLockfile" "$cacheLockfile"; then
> +      # If the diff failed, first double-check that the file exists, so we can
> +      # give a friendlier error msg.

Line wrapping manually here looks a bit weird since lines below are way longer
```suggestion
      # If the diff failed, double-check that the file exists so we can give a friendlier error message.
```
