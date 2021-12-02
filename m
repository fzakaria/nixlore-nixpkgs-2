From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 02 Dec 2021 00:34:06 +0000
Message-ID: <124556.rc760676347@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc760652299@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc760652299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760676347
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

`--inherit-argv0` sounds good. :+1:
