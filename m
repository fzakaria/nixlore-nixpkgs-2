From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Sun, 07 Mar 2021 17:14:36 +0000
Message-ID: <90065.rc589060126@nixpkgs.nixlore.dev>
In-Reply-To: <90065.rc579821227@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev> <90065.rc579821227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#discussion_r589060126
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
> @@ -78,6 +78,13 @@ assert (versionAtLeast version "4.9");
>    PROC_KCORE         = no; # Exposes kernel text image layout
>    INET_DIAG          = no; # Has been used for heap based attacks in the past
>  
> +  # INET_DIAG=n causes the following options to not exist anymore, but since they are defined in common-config.nix,
> +  # make them optional
> +  INET_DIAG_DESTROY = option no;

```
error: The option value `settings.INET_DIAG_DESTROY' in `structuredExtraConfig' is not of type `submodule'.
```

Maybe this could be made to work by adjusting the type a bit, but I don't think there's much point investing any effort into that when we can leave it as `option no`.
