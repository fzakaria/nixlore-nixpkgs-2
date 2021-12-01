From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 20:02:17 +0000
Message-ID: <124556.rc760529775@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc759831797@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc759831797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760529775
X-GitHub-Login: bergkvist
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

I'm guessing we want to crash the program if setenv fails, so how about something like this?
```sh
printf '%s' "assert(setenv(\"$key\", \"$value\", 0) == 0);"
```

As far as I can tell there are 2 reasons setenv might fail: insufficient memory and variable name containing `=`, which we can catch during code generation instead of during runtime.
