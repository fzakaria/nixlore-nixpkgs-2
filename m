From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sun, 05 Sep 2021 01:02:27 +0000
Message-ID: <136696.rc702346962@nixpkgs.nixlore.dev>
In-Reply-To: <136696.rc702294180@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev> <136696.rc702294180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#discussion_r702346962
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -121,14 +121,17 @@ exitHandler() {
>      set +e
>  
>      if [ -n "${showBuildStats:-}" ]; then
> -        times > "$NIX_BUILD_TOP/.times"
> -        local -a times=($(cat "$NIX_BUILD_TOP/.times"))
> +        buildTimes=()
> +        while read -r line; do

Yeah I tried that first, I didn't know as well, but there was a shellcheck warning, it taught me something.
Basically if you do a pipe in a loop it doesn't modify the variable in the outer context. (I'm sure you've figured it out, just putting it out for other people wondering).
