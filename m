From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 23:34:00 +0000
Message-ID: <124556.rc760652299@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760652299
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,274 @@
> [...]
> +    hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
> +    while [ -e "$hidden" ]; do
> +      hidden="${hidden}_"
> +    done
> +    mv "$prog" "$hidden"
> +    # Silence warning about unexpanded $0:
> +    # shellcheck disable=SC2016
> +    makeBinaryWrapper "$hidden" "$prog" --argv0 '$0' "${@:2}"

```suggestion
    makeBinaryWrapper "$hidden" "$prog" --argv0 "$(basename "$prog")" "${@:2}"
```
otherwise we get erroneous behaviour like this:
```
execve("/nix/store/sz6zhvzifmh8mj0frqmn0zmza2kzcirb-foo/bin/.foo-wrapped", ["$0"], 0x13712a0 /* 76 vars */) = 0
```

could you add a test for the generated executables as well?
