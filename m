From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Fri, 17 Sep 2021 20:09:00 +0000
Message-ID: <137601.rc711322634@nixpkgs.nixlore.dev>
In-Reply-To: <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.patch.4687d7523bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r711322634
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
> @@ -1,17 +1,23 @@
> [...]
>      install -D -m0644 -t $out/etc services protocols
>    '';
>  
> +  setupHook = writeText "setup-hook" ''
> +    export NIX_ETC_PROTOCOLS=@out@/etc/protocols
> +    export NIX_ETC_SERVICES=@out@/etc/services
> +  '';
> +

```bash
nix-shell -I nixpkgs=/home/fmzakari/code/github.com/NixOS/nixpkgs -p iana-etc

[nix-shell:~/code/github.com/NixOS/nixpkgs]$ env | grep NIX_ETC
NIX_ETC_SERVICES=/nix/store/aj866hr8fad8flnggwdhrldm0g799ccz-iana-etc-20210225/etc/services
NIX_ETC_PROTOCOLS=/nix/store/aj866hr8fad8flnggwdhrldm0g799ccz-iana-etc-20210225/etc/protocols
```
