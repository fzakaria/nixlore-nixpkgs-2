From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 30 Sep 2021 15:27:31 +0000
Message-ID: <124556.rc719521965@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r719521965
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,198 @@
> [...]
> +    local argv0 n params cmd main flagsBefore flags
> +    local uses_prefix uses_suffix uses_concat3
> +    local executable=$(escapeStringLiteral "$1")
> +    local params=("$@")
> +
> +    for ((n = 1; n < ${#params[*]}; n += 1)); do
> +        p="${params[$n]}"
> +        if [[ "$p" == "--set" ]]; then

Use a `case` statement:
```bash
case $p in # no quoting needed here
    --set) …;;
    …
    *) …;;
esac
```
