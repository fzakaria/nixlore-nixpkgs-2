From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 30 Sep 2021 15:05:00 +0000
Message-ID: <124556.rc719501150@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc719491558@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc719491558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r719501150
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,198 @@
> [...]
> +    local value=$(escapeStringLiteral "$2")
> +    printf "%s" "putenv(\"$key=$value\");"
> +}
> +
> +# setDefaultEnv KEY VALUE
> +setDefaultEnv() {
> +    local key=$(escapeStringLiteral "$1")
> +    local value=$(escapeStringLiteral "$2")

There's no quoting issue here. Look for "assignment statements" in https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameters

Shellcheck does warn about masking return values, but it's not like `escapeStringLiteral` can fail.
