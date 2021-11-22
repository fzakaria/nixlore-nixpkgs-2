From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kTLS
Date: Mon, 22 Nov 2021 14:00:56 +0000
Message-ID: <146983.rc754305541@nixpkgs.nixlore.dev>
In-Reply-To: <146983.patch.2a8e2199ecfc@nixpkgs.nixlore.dev>
References: <146983@nixpkgs.nixlore.dev> <146983.patch.2a8e2199ecfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146983#discussion_r754305541
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -213,6 +213,11 @@ let
>        MPTCP           = whenAtLeast "5.6" yes;
>        MPTCP_IPV6      = whenAtLeast "5.6" yes;
>        INET_MPTCP_DIAG = whenAtLeast "5.9" (mkDefault module);
> +
> +      # Kernel TLS
> +      TLS         = whenAtLeast "4.13" yes;
> +      TLS_DEVICE  = whenAtLeast "4.18" yes;
> +      TLS_TOE     = whenAtLeast "5.5" yes;

Not sure about this one. It's described as "Enable kernel support for legacy HW offload of the TLS protocol,
which is incompatible with the Linux networking stack semantics." and idk if that's something we want.

The other two are probably fine.
