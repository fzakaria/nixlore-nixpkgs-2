From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper.sh, ld-wrapper.sh: unexpand @files
Date: Mon, 18 Sep 2023 16:07:22 +0000
Message-ID: <255496.rc1328959748@nixpkgs.nixlore.dev>
In-Reply-To: <255496.rc1328100834@nixpkgs.nixlore.dev>
References: <255496@nixpkgs.nixlore.dev> <255496.rc1328100834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255496#discussion_r1328959748
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -123,6 +123,7 @@ expandResponseParams() {
>      local arg
>      for arg in "$@"; do
>          if [[ "$arg" == @* ]]; then
> +            export NIX_RESPONSE_FILE_EXPANDED=1

Actually it looks like the distinction is important on darwin where `ld64` may not support response files:
https://github.com/NixOS/nixpkgs/blob/f81112bbb0f357b80333300c4702ff7538096156/pkgs/stdenv/darwin/default.nix#L511
