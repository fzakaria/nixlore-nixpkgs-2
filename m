From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux config: enable Landlock LSM
Date: Sat, 21 Aug 2021 10:25:37 +0000
Message-ID: <133618.rc693336899@nixpkgs.nixlore.dev>
In-Reply-To: <133618.patch.a045864f59de@nixpkgs.nixlore.dev>
References: <133618@nixpkgs.nixlore.dev> <133618.patch.a045864f59de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133618#discussion_r693336899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -443,6 +443,9 @@ let
>        SECURITY_SELINUX_BOOTPARAM_VALUE = whenOlder "5.1" (freeform "0"); # Disable SELinux by default
>        # Prevent processes from ptracing non-children processes
>        SECURITY_YAMA                    = option yes;
> +      # The goal of Landlock is to enable to restrict ambient rights (e.g. global filesystem access) for a set of processes. this does not have any effect if a
> +      # program does not support it

```suggestion
      # The goal of Landlock is to enable to restrict ambient rights (e.g. global filesystem access) for a set of processes.
      # This does not have any effect if a program does not support it
```
