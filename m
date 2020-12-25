From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Fri, 25 Dec 2020 14:39:26 +0000
Message-ID: <101142.rc548880207@nixpkgs.nixlore.dev>
In-Reply-To: <101142.rc548857384@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev> <101142.rc548857384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#discussion_r548880207
X-GitHub-Login: DavHau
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

I'm sorry for your loss of time through this. I will take more care next time when applying shellcheck recommendations.
The problem is already solved via https://github.com/NixOS/nixpkgs/pull/106830

Hopefully such incidents will become less likely as soon as shellcheck is going to be incorporated as a github action.
