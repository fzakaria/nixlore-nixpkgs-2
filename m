From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kTLS
Date: Mon, 22 Nov 2021 14:25:15 +0000
Message-ID: <146983.rc754326314@nixpkgs.nixlore.dev>
In-Reply-To: <146983.rc754305541@nixpkgs.nixlore.dev>
References: <146983@nixpkgs.nixlore.dev> <146983.rc754305541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146983#discussion_r754326314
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

Ubuntu does this:
```
CONFIG_TLS                                      policy<{'amd64': 'm', 'arm64': 'm', 'armhf': 'm', 'ppc64el': 'm', 's390x': 'm'}>
CONFIG_TLS_DEVICE                               policy<{'amd64': 'y', 'arm64': 'y', 'armhf': 'y', 'ppc64el': 'y', 's390x': 'y'}>
CONFIG_TLS_TOE                                  policy<{'amd64': 'n', 'arm64': 'n', 'armhf': 'n', 'ppc64el': 'n', 's390x': 'n'}>
```
And says in their changelog:
```
    - [Config] annotations: CRYPTO_DEV_CHELSIO_TLS depends on legacy (and largely
      unmantained) TLS_TOE
```
Fedora (and RHEL) don't enable it either, see https://src.fedoraproject.org/rpms/kernel/blob/rawhide/f/kernel-x86_64-fedora.config and https://src.fedoraproject.org/rpms/kernel/blob/rawhide/f/kernel-x86_64-rhel.config.

So my vote would be `TLS` as module, `TLS_DEVICE` yes and no `TLS_TOE`.
