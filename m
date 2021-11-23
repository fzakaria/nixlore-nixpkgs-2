From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kTLS
Date: Tue, 23 Nov 2021 16:43:56 +0000
Message-ID: <146983.rc755322075@nixpkgs.nixlore.dev>
In-Reply-To: <146983.rc754552464@nixpkgs.nixlore.dev>
References: <146983@nixpkgs.nixlore.dev> <146983.rc754552464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146983#discussion_r755322075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -213,6 +213,10 @@ let
>        MPTCP           = whenAtLeast "5.6" yes;
>        MPTCP_IPV6      = whenAtLeast "5.6" yes;
>        INET_MPTCP_DIAG = whenAtLeast "5.9" (mkDefault module);
> +
> +      # Kernel TLS
> +      TLS         = whenAtLeast "4.13" yes;

If users are deliberately opting out of automatic module loading, that's on them.  They can either load the module themselves, or they can turn on automatic loading.  It's not for us to guess what modules they might like to have loaded.
