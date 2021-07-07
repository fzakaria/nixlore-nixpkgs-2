From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Wed, 07 Jul 2021 04:58:22 +0000
Message-ID: <129449.rc665043256@nixpkgs.nixlore.dev>
In-Reply-To: <129449.rc664689775@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev> <129449.rc664689775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#discussion_r665043256
X-GitHub-Login: ddz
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

While awkward, this form is needed because [boot.initrd.secrets](https://nixos.org/manual/nixos/stable/options.html#opt-boot.initrd.secrets) takes full paths for the attribute name and this change roots them under `/initrd-secrets` (e.g. `/initrd-secrets/etc/dropbear/dropbear_rsa_host_key`). I added a comment to the change to clarify why that form is used.
