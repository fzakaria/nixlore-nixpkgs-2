From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Mon, 03 Apr 2023 11:29:15 +0000
Message-ID: <218783.rc1155835328@nixpkgs.nixlore.dev>
In-Reply-To: <218783.rc1155832286@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.rc1155832286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1155835328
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

(I understand that you found it difficult to get working with the glob expressed in Nix, but I think we should take the time to make sure that the API is the best it can be, since it's difficult to change later.  If you want to decouple that from fixing the Rust stuff, you can probably take inspiration from the code above?)
