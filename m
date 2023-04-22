From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: add extensions search path to setup hook
Date: Sat, 22 Apr 2023 20:36:58 +0000
Message-ID: <188616.rc1174460641@nixpkgs.nixlore.dev>
In-Reply-To: <188616.patch.eea95ff4daff@nixpkgs.nixlore.dev>
References: <188616@nixpkgs.nixlore.dev> <188616.patch.eea95ff4daff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188616#discussion_r1174460641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/setup-hook-3.0.sh b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
> @@ -14,6 +16,10 @@ addGuileLibPath () {
>      if test -d "$1/lib/guile/3.0/site-ccache"; then
>          export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/lib/guile/3.0/site-ccache"
>      fi
> +
> +    if test -d "$1/lib/guile/3.0/extensions"; then

This should be using new test
