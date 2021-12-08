From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage1: copy initrd secrets into place after special mounts
Date: Wed, 08 Dec 2021 14:30:15 +0000
Message-ID: <129449.rc764916727@nixpkgs.nixlore.dev>
In-Reply-To: <129449.rc764251049@nixpkgs.nixlore.dev>
References: <129449@nixpkgs.nixlore.dev> <129449.rc764251049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129449#discussion_r764916727
X-GitHub-Login: ddz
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

Hello! @SuperSandro2000 [suggested the same thing here](https://github.com/NixOS/nixpkgs/pull/129449#discussion_r664689775), but that changes the output and paths assigned to `secret` (they would have `/.initrd-secrets/` still prepended vs. being the full path specified as the attribute name to `boot.initrd.secrets`). I chose this approach rather than having to strip the first path component inside the loop, which would be less precise. In addition, `-not -type d` is not equivalent to explicitly including files (`-type f`), it could include links, sockets, device nodes, etc. 

I tried to explain the above in the comment preceding the loop, but if it's still not clear to reviewers, I should try to clarify more.
