From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 06:51:31 +0000
Message-ID: <218441.rc1340960688@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1329425070@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1329425070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1340960688
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,93 @@
> [...]
> +    boot.initrd.systemd = {
> +      storePaths = with pkgs; [
> +        gnugrep
> +        libinput
> +        xkeyboard_config
> +        systemd
> +        unl0kr
> +      ];

SGTM. I've reduced systemd to just systemd's systemd-reply-password binary, and pulled that from `config.boot.initrd.systemd.package`.

I will leave this comment thread open for me to look into reducing the size of other dependencies if possible.
