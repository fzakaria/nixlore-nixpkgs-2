From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper.sh, ld-wrapper.sh: unexpand @files
Date: Sun, 17 Sep 2023 14:26:50 +0000
Message-ID: <255496.rc1328100834@nixpkgs.nixlore.dev>
In-Reply-To: <255496.patch.849378dc87a7@nixpkgs.nixlore.dev>
References: <255496@nixpkgs.nixlore.dev> <255496.patch.849378dc87a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255496#discussion_r1328100834
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -123,6 +123,7 @@ expandResponseParams() {
>      local arg
>      for arg in "$@"; do
>          if [[ "$arg" == @* ]]; then
> +            export NIX_RESPONSE_FILE_EXPANDED=1

It's not clear why a new environment variable is used here instead of setting `NIX_LD_USE_RESPONSE_FILE=1`
