From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 20:23:03 +0000
Message-ID: <124556.rc760542865@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759831797@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759831797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760542865
X-GitHub-Login: samueldr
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

I `exit(1)` *equivalent enough* with an `assert()` return value?

I'm reading it's likely to be 134 (128 + SIGABRT), tbf I haven't tested.

Is there value in ensuring it exits in a similar manner?
