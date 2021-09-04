From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sat, 04 Sep 2021 15:01:13 +0000
Message-ID: <136696.rc702294180@nixpkgs.nixlore.dev>
In-Reply-To: <136696.patch.4a18d7f42cb3@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev> <136696.patch.4a18d7f42cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#discussion_r702294180
X-GitHub-Login: veprbl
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

I wonder if this could work to give a bit more natural code ordering
```suggestion
        times | while read -r line; do
```
