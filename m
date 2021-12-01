From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 20:31:24 +0000
Message-ID: <124556.rc760548333@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759831797@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759831797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760548333
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,260 @@
> [...]
> +}
> +
> +# setDefaultEnv KEY VALUE
> +setDefaultEnv() {
> +    local key value
> +    key=$(escapeStringLiteral "$1")
> +    value=$(escapeStringLiteral "$2")
> +    printf '%s' "setenv(\"$key\", \"$value\", 0);"

it's more likely to be equivalent to `raise(SIGABRT)`/`abort()`, which would indeed be better than using exit!
