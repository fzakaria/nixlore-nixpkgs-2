From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-ssh: allow empty hostKeys
Date: Mon, 24 Oct 2022 21:25:35 +0000
Message-ID: <197382.rc1003783760@nixpkgs.nixlore.dev>
In-Reply-To: <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
References: <197382@nixpkgs.nixlore.dev> <197382.patch.3c1906b2023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197382#discussion_r1003783760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -134,20 +134,16 @@ in
>        ${cfg.extraConfig}
>      '';
>    in mkIf (config.boot.initrd.network.enable && cfg.enable) {
> +    warnings =
> +      if cfg.hostKeys == []
> +      then [ ''boot.initrd.network.ssh.hostKeys is empty, sshd won't work unless you provide keys manually.
> +               '' ]

```suggestion
      then [ "boot.initrd.network.ssh.hostKeys is empty, sshd won't work unless you provide keys manually." ]
```
