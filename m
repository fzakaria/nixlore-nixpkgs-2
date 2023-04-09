From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Sun, 09 Apr 2023 08:51:09 +0000
Message-ID: <218783.rc1161249875@nixpkgs.nixlore.dev>
In-Reply-To: <218783.rc1155832286@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.rc1155832286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1161249875
X-GitHub-Login: timbertson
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

I agree it's worth attempting to get something proper that doesn't fall over if you include a `*`.

But the example you give would require path globs. I was only intending to support filename globs, so I still don't know if the two are compatible. If we make it a full path glob, then the user has to know upfront what (recursive) path patterns there would be.
