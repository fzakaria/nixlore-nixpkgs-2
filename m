From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Sun, 06 Nov 2022 20:07:35 +0000
Message-ID: <197254.rc1014885192@nixpkgs.nixlore.dev>
In-Reply-To: <197254.patch.753f883c35d0@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev> <197254.patch.753f883c35d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#discussion_r1014885192
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -342,6 +342,14 @@ checkFS() {
>      return 0
>  }
>  
> +escapeFstab() {
> +    local original="$1"
> +
> +    # Replace space
> +    escaped="${original// /\\040}"

```suggestion
    local escaped="${original// /\\040}"
```
