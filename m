From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 03:43:02 +0000
Message-ID: <124556.rc759831604@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r759831604
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,260 @@
> [...]
> +    env=$(escapeStringLiteral "$1")
> +    sep=$(escapeStringLiteral "$2")
> +    val=$(escapeStringLiteral "$3")
> +    printf '%s' "set_env_suffix(\"$env\", \"$sep\", \"$val\");"
> +}
> +
> +# setEnv KEY VALUE
> +setEnv() {

perhaps this (and the other functions) should apply checks whether the given key is valid at all. especially with putenv we could see nasty surprises if someone typos `--set-default VAR= value` for any reason
