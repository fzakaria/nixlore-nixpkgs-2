From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Mon, 13 Jun 2022 19:45:21 +0000
Message-ID: <176152.rc896075253@nixpkgs.nixlore.dev>
In-Reply-To: <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r896075253
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -170,6 +159,10 @@ if [ "$dontLink" != 1 ]; then
>      export NIX_LINK_TYPE_@suffixSalt@=$linkType
>  fi
>  
> +if [[ -e @out@/nix-support/add-local-cflags-before.sh ]]; then
> +    source @out@/nix-support/add-local-cflags-before.sh

```suggestion
if [[ -e @out@/nix-support/default-target-cflags-before.sh ]]; then
    source @out@/nix-support/default-target-cflags-before.sh
```
