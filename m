From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 20:44:47 +0000
Message-ID: <176152.rc892850326@nixpkgs.nixlore.dev>
In-Reply-To: <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892850326
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -81,29 +70,29 @@ fi
> [...]
> +
> +        path=""
> +        case "$p" in
> +            -I/* | -L/*) path=${p:2} ;;
> +            -I | -L | -isystem) path=$p2 n+=1 ;;
> +        esac
> +
> +        if badPath "$path"; then

```suggestion
        if test -N "$path" && badPath "$path"; then
```
I am not sure `badPath` should be happy with the empty path, an in any case I rather not rely on that.
