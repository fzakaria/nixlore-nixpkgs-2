From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Tue, 06 Jul 2021 16:03:20 +0000
Message-ID: <129449.rc664689618@nixpkgs.nixlore.dev>
In-Reply-To: <129449.patch.30b97d7ccaf2@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev> <129449.patch.30b97d7ccaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#discussion_r664689618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -119,6 +119,14 @@ specialMount() {
>  }
>  source @earlyMountScript@
>  
> +# Copy initrd secrets staged into /initrd-secrets to their real destinations
> +if [ -d "/initrd-secrets" ]; then
> +    for secret in $(cd "/initrd-secrets"; find . -type f); do
> +        mkdir -p $(dirname "/$secret")
> +	cp "/initrd-secrets/$secret" "$secret"

```suggestion
    cp "/initrd-secrets/$secret" "$secret"
```
