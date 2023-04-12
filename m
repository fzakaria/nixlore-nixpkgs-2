From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 17:56:38 +0000
Message-ID: <169116.rc1164468329@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163762002@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163762002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164468329
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -217,6 +229,36 @@ in
>  
>      boot.initrd.secrets = listToAttrs
>        (map (path: nameValuePair (initrdKeyPath path) path) cfg.hostKeys);
> +
> +    # Systemd initrd stuff
> +    boot.initrd.systemd = mkIf config.boot.initrd.systemd.enable {
> +      users.sshd = { uid = 1; group = "sshd"; };

The assertion was actually extremely easy to add by moving the code for this to the `users-groups.nix` module, which is arguably a more appropriate location anyway.
