From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 07:57:29 +0000
Message-ID: <169116.rc1163764464@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1163764464
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -217,6 +229,36 @@ in
> [...]
> +        # neither would nor could do this
> +        preStart = flip concatMapStrings cfg.hostKeys (path: ''
> +          /bin/chmod 0600 "${initrdKeyPath path}"
> +        '');
> +        unitConfig.DefaultDependencies = false;
> +        serviceConfig = {
> +          ExecStart = "${package}/bin/sshd -D -f /etc/ssh/sshd_config";
> +          Type = "simple";

That's the default. I'd rather see something along the lines of:
```
KillMode=process
Restart=on-failure
```
