From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Tue, 07 Dec 2021 18:14:45 +0000
Message-ID: <129449.rc764251049@nixpkgs.nixlore.dev>
In-Reply-To: <129449.patch.30b97d7ccaf2@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev> <129449.patch.30b97d7ccaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#discussion_r764251049
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -119,6 +119,18 @@ specialMount() {
> [...]
>  
> +# Copy initrd secrets from /.initrd-secrets to their actual destinations
> +if [ -d "/.initrd-secrets" ]; then
> +    #
> +    # Secrets are named by their full destination pathname and stored
> +    # under /.initrd-secrets/
> +    #
> +    for secret in $(cd "/.initrd-secrets"; find . -type f); do

```suggestion
    for secret in $(find /.initrd-secrets -not -type d); do
```
