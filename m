From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: update renamed sshd config options
Date: Sat, 21 Jan 2023 22:30:47 +0000
Message-ID: <211979.rc1083343136@nixpkgs.nixlore.dev>
In-Reply-To: <211979.patch.549952b2e072@nixpkgs.nixlore.dev>
References: <211979@nixpkgs.nixlore.dev> <211979.patch.549952b2e072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211979#discussion_r1083343136
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -132,9 +132,9 @@ in
>        Ciphers ${concatStringsSep "," sshdCfg.ciphers}
>        MACs ${concatStringsSep "," sshdCfg.macs}
>  
> -      LogLevel ${sshdCfg.logLevel}
> +      LogLevel ${sshdCfg.options.LogLevel}

shouldn't it be `settings` instead of `options` ? other than that LGTM. It's a bit weird that the sshd_config writing logic is duplicated since it leads to this kind of issues
