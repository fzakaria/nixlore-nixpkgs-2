From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 23:58:34 +0000
Message-ID: <255208.rc1328168416@nixpkgs.nixlore.dev>
In-Reply-To: <255208.patch.df8b425f8990@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev> <255208.patch.df8b425f8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#discussion_r1328168416
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
> @@ -193,8 +193,10 @@ makeCWrapper() {
>  
>  addFlags() {
>      local n flag before after var
> +    set -f
>      # shellcheck disable=SC2086
>      before=($1) after=($2)
> +    set +f

```suggestion
    set -o noglob
    # shellcheck disable=SC2086
    before=($1) after=($2)
    set +o noglob
```
