From: "CamoCatX" <CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added security to hardened.nix profile
Date: Mon, 28 Aug 2023 21:49:12 +0000
Message-ID: <248060.rc1307994236@nixpkgs.nixlore.dev>
In-Reply-To: <248060.rc1306449337@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev> <248060.rc1306449337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060#discussion_r1307994236
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -115,4 +114,8 @@ with lib;
>    # Ignore outgoing ICMP redirects (this is ipv4 only)
>    boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
>    boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
> +  # Disabling this so  an attacker cannot gain root access by passing init=/bin/sh as a kernel parameter.
> +  boot.loader.systemd-boot.editor = false;

> (and is useless, this is not a compile time option.)

What do you mean?
