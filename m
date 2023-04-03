From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Mon, 03 Apr 2023 11:25:49 +0000
Message-ID: <218783.rc1155832286@nixpkgs.nixlore.dev>
In-Reply-To: <218783.patch.0bffcc3f3cef@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.patch.0bffcc3f3cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1155832286
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -49,8 +49,14 @@ stripDirs() {
> [...]
>      local paths="$3"
>      local stripFlags="$4"
> +    local excludeFlags=()
>      local pathsNew=
>  
> +    local ext
> +    for ext in ${stripExcludeExtensions:-}; do
> +      excludeFlags+=(-a '!' -name "*.$ext")

I wonder if we could make this more general?  e.g. in Linux we want to avoid stripping certain glob patterns:

https://github.com/NixOS/nixpkgs/blob/d59c85209d3d43b9867694b5c747db32ce977c7e/pkgs/os-specific/linux/kernel/manual-config.nix#L376-L379

IIRC bash can do negative globs, so if we had a mechanism for populating `stripDebugList` based on a glob pattern by setting a Nix attribute, that would solve both cases.
