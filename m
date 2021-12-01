From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 03:41:14 +0000
Message-ID: <124556.rc759830992@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r759830992
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,260 @@
> [...]
> +    result=${1//$'\\'/$'\\\\'}
> +    result=${result//\"/'\"'}
> +    result=${result//$'\n'/"\n"}
> +    result=${result//$'\r'/"\r"}
> +    printf '%s' "$result"
> +}
> +
> +concat3Fn() {

if all libcs involved support asprintf that would be a much simpler way to write this (and maybe the other functions). we've checked gnu and musl, absolutely cannot find our way around the apple docs to figure out whether darwin does.
