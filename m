From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpu-x: 4.5.1 -> 4.5.2
Date: Tue, 22 Nov 2022 13:28:17 +0000
Message-ID: <202330.rc1029327119@nixpkgs.nixlore.dev>
In-Reply-To: <202330.patch.ee04a188bd7d@nixpkgs.nixlore.dev>
References: <202330@nixpkgs.nixlore.dev> <202330.patch.ee04a188bd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202330#discussion_r1029327119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpu-x/default.nix b/pkgs/applications/misc/cpu-x/default.nix
> @@ -9,15 +9,20 @@
>  , libXtst
>  }:
>  
> +# Known issues:
> +# - The daemon can't be started from the GUI, because pkexec requires a shell
> +#   registered in /etc/shells. The nix's bash is not in there when running
> +#   cpu-x from nixpkgs.

I have quite some shells in there.

```
$ cat /etc/shells
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/nix/store/bap4d0lpcrhpwmpb8ayjcgkmvfj62lnq-bash-interactive-5.1-p16/bin/bash
/nix/store/bap4d0lpcrhpwmpb8ayjcgkmvfj62lnq-bash-interactive-5.1-p16/bin/sh
/bin/sh
```
