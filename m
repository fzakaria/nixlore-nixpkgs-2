From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Wed, 12 Apr 2023 20:08:00 +0000
Message-ID: <218783.rc1164594296@nixpkgs.nixlore.dev>
In-Reply-To: <218783.rc1155832286@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.rc1155832286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1164594296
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

We could use bash's globstar option, which would allow extension globbing with a pattern like "**/*.so".
