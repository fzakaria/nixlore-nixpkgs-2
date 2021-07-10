From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sat, 10 Jul 2021 08:58:42 +0000
Message-ID: <120015.c877600758@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-877600758
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rust program replacing the perl script seems to be the wrong direction
to me.

Nix now has a built-in called closureInfo we could use for dependency
solving.

E.g. my initrd generator looks like this:

https://github.com/arianvp/server-optimised-nixos/blob/master/lib/make-initrd.nix

On Sat, 10 Jul 2021, 03:05 Will Fancher, ***@***.***> wrote:

> *@ElvishJerricco* commented on this pull request.
> ------------------------------
>
> In nixos/modules/system/boot/luksroot.nix
> <https://github.com/NixOS/nixpkgs/pull/120015#discussion_r667268470>:
>
> >      environment.systemPackages = [ pkgs.cryptsetup ];
> +
> +    boot.initrd.emergencyPackages = [ pkgs.cryptsetup ];
>
> Why would this mean that? This only governs the packages available on PATH
> in initrd in case you go to emergency/rescue mode in stage 1
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/120015#discussion_r667268470>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIZHGNSB4MMOXASRKULTW6MGRANCNFSM43JMAKKQ>
> .
>
