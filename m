From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kTLS
Date: Tue, 23 Nov 2021 08:23:41 +0000
Message-ID: <146983.rc754883906@nixpkgs.nixlore.dev>
In-Reply-To: <146983.rc754552464@nixpkgs.nixlore.dev>
References: <146983@nixpkgs.nixlore.dev> <146983.rc754552464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146983#discussion_r754883906
X-GitHub-Login: Izorkin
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

If use a hardened profile, the TLS module is not automatically loaded.
Kernel size when using a TLS module: - 6562752 bytes (6,3M), without module - 6612512 bytes (6,4M). The size differs by only 48 kb.
