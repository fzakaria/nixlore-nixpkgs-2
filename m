From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:17:56 +0000
Message-ID: <169116.rc1164425113@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163764464@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163764464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164425113
X-GitHub-Login: ElvishJerricco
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

I find it better to be explicit with `Type` anyway, if only to make it obvious at a glance what it is.

@dasJ Can you explain what that would do? Sounds like it would keep ssh sessions alive when ssh is killed, and sshd would restart whenever it fails? I guess that makes sense.
