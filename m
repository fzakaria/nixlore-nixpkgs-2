From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: use certificate from NIX_SSL_CERT_FILE
Date: Thu, 30 Nov 2023 23:41:19 +0000
Message-ID: <259179.rc1411418575@nixpkgs.nixlore.dev>
In-Reply-To: <259179.patch.7210daf05a7c@nixpkgs.nixlore.dev>
References: <259179@nixpkgs.nixlore.dev> <259179.patch.7210daf05a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259179#discussion_r1411418575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -19,8 +19,12 @@ curl=(
> [...]
> -    curl+=(--insecure)
> +if [ -n "$NIX_SSL_CERT_FILE" ]; then
> +    curl+=(--cacert $NIX_SSL_CERT_FILE)
> +else
> +    if ! [ -f "$SSL_CERT_FILE" ]; then
> +        curl+=(--insecure)
> +    fi
>  fi

```suggestion
elif ! [ -f "$SSL_CERT_FILE" ]; then
    curl+=(--insecure)
fi
```
