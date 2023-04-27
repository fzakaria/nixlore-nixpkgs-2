From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Thu, 27 Apr 2023 08:11:37 +0000
Message-ID: <183314.rc1178781632@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc1177757711@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc1177757711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r1178781632
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -514,8 +516,21 @@ sub in {
> [...]
> +        }
>      }
>  }
> +if ($useLVM) {
> +    push @attrs, "boot.initrd.services.lvm.enable = true;\n\n";
> +}
> +if ($useSwraid) {
> +    push @attrs, "boot.initrd.services.swraid.enable = true;\n\n"

No, the last statement in a block does not need to be terminated by a semicolon. It would be good for consistency's sake though.
```suggestion
    push @attrs, "boot.initrd.services.swraid.enable = true;\n\n";
```
