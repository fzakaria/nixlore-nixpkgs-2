From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use a temporary file for reponse file
Date: Tue, 01 Aug 2023 04:37:27 +0000
Message-ID: <245282.rc1280100012@nixpkgs.nixlore.dev>
In-Reply-To: <245282.patch.6f2b3ba027f0@nixpkgs.nixlore.dev>
References: <245282@nixpkgs.nixlore.dev> <245282.patch.6f2b3ba027f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245282#discussion_r1280100012
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -246,10 +246,13 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
>  fi
> 
>  if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
> -    exec @prog@ @<(printf "%q\n" \
> +    responseFile=$(mktemp --tmpdir cc-params.XXXXXXXXXX)

```suggestion
    responseFile=$(mktemp --tmpdir cc-params.XXXXXX)
```
https://github.com/NixOS/nixpkgs/pull/178626
