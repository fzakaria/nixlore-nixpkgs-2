From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable X86_SGX and X86_SGX_KVM on x86
Date: Sun, 28 Nov 2021 16:27:52 +0000
Message-ID: <147693.rc757920247@nixpkgs.nixlore.dev>
In-Reply-To: <147693.patch.1f65b4c41697@nixpkgs.nixlore.dev>
References: <147693@nixpkgs.nixlore.dev> <147693.patch.1f65b4c41697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147693#discussion_r757920247
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -473,6 +473,11 @@ let
>  
>        # Detect buffer overflows on the stack
>        CC_STACKPROTECTOR_REGULAR = {optional = true; tristate = whenOlder "4.18" "y";};
> +    } // optionalAttrs (with stdenv.hostPlatform; system == "i686-linux" || system == "x86_64-linux") {

```suggestion
    } // optionalAttrs stdenv.hostPlatform.isx86 {
```
