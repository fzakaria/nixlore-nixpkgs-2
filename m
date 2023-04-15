From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 15 Apr 2023 20:59:44 +0000
Message-ID: <169116.rc1167637234@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.e70b42bf612e@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.e70b42bf612e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1167637234
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -639,10 +689,52 @@ in {
>        "/etc/profiles/per-user/$USER"
>      ];
>  
> +    # systemd initrd
> +    boot.initrd.systemd = lib.mkIf config.boot.initrd.systemd.enable {
> +      contents = {
> +        "/etc/passwd".text = ''

when initrd ssh on, the output is
```
-sh-5.2# cat /etc/passwd
messagebus:x:4:4::/var/empty:
nobody:x:65534:65534::/var/empty:
root:x:0:0::/var/empty:
sshd:x:1:1::/var/empty:
systemd-network:x:152:152::/var/empty:
```
I think root home directory should be `/root`, and the root shell should be `${boot.initrd.network.ssh.shell}`
