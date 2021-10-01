From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 01 Oct 2021 13:29:00 +0000
Message-ID: <124556.rc720246208@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc719491558@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc719491558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r720246208
X-GitHub-Login: bergkvist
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

Yeah, I get this warning from shellcheck:
```
Declare and assign separately to avoid masking return values.shellcheck(SC2155)
```

If I understand correctly, I need to change from

```bash
local key=$(escapeStringLiteral "$1")
local value=$(escapeStringLiteral "$2")
```

to:

```bash
local key value
key=$(escapeStringLiteral "$1")
value=$(escapeStringLiteral "$2")
```
