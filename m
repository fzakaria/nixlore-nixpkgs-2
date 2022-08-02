From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: actually fix split BTFs
Date: Tue, 02 Aug 2022 13:22:37 +0000
Message-ID: <184812.rc935590394@nixpkgs.nixlore.dev>
In-Reply-To: <184812.rc935588066@nixpkgs.nixlore.dev>
References: <184812@nixpkgs.nixlore.dev> <184812.rc935588066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184812#discussion_r935590394
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -6,6 +6,7 @@
>  , gmp ? null
>  , libmpc ? null
>  , mpfr ? null
> +, pahole ? null

It is _technically_ optional here, so this is _technically_ correct. That said, the kernel build hard-depends on it, so it's probably a good idea to make it non-optional here too.
