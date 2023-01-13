From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] shadow: only use tcb where available
Date: Fri, 13 Jan 2023 10:00:24 +0000
Message-ID: <210259.rc1069170931@nixpkgs.nixlore.dev>
In-Reply-To: <210259.patch.c2ae1909f758@nixpkgs.nixlore.dev>
References: <210259@nixpkgs.nixlore.dev> <210259.patch.c2ae1909f758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210259#discussion_r1069170931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -6,7 +6,7 @@
>  , libxcrypt
>  , glibcCross ? null
>  , pam ? null
> -, withTcb ? stdenv.isLinux, tcb
> +, withTcb ? lib.meta.availableOn stdenv.hostPlatform tcb, tcb

The problem with this is, that when we change the platform of tcb for some reason, we could trigger a mass rebuild or silently disable a feature without realizing it. Using isGnu here would duplicate code but IMO I would prefer it.
