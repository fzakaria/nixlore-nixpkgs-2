From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 02 Dec 2021 00:18:26 +0000
Message-ID: <124556.rc760670414@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc760652299@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc760652299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760670414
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

the trick is that this `$0` ends up in the generated wrapper like so:
```
exec -a "$0" "/nix/store/rz6w8y7aci147cy3i2hiw5m7v9nyssm2-foo/bin/.foo-wrapped"  "$@"
```
would argue that all other uses of this trick (eg `--set FOO '$BAR'`) are highly suspect, and adding special casing to enable one specific instance seems like a detriment rather than an improvement. not modifying argv[0] would be fine, but it should be predicated on `--argv0` not being given instead of on the value it receives
