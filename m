From: "pkral78" <pkral78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Fri, 25 Dec 2020 11:10:34 +0000
Message-ID: <101142.rc548857384@nixpkgs.nixlore.dev>
In-Reply-To: <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.patch.05fa0f1a2ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r548857384
X-GitHub-Login: pkral78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -115,17 +127,17 @@ autoPatchelfFile() {
> [...]
>      # We're going to find all dependencies based on ldd output, so we need to
>      # clear the RPATH first.
> -    patchelf --remove-rpath "$toPatch"
> +    runPatchelf --remove-rpath "$toPatch"
>  
> -    local missing="$(
> +    local missing
> +    missing="$(

This actually breaks autoPatchelf. 

See https://tldp.org/LDP/abs/html/localvar.html what Evgeniy Ivanov points out.
When ldd complains that file is not a dynamic executable, it return exit code 1. By this refactoring this exit code bubbles up and builder fails. It took me some time to figure this out.
