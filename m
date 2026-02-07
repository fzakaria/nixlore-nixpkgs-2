From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Document dhcp requirement for listenAddress
Date: Sat, 07 Feb 2026 10:37:08 +0000
Message-ID: <214539.rc2777407845@nixpkgs.nixlore.dev>
In-Reply-To: <214539.patch.63b76d59cd79@nixpkgs.nixlore.dev>
References: <214539@nixpkgs.nixlore.dev> <214539.patch.63b76d59cd79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214539#discussion_r2777407845
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -221,6 +221,11 @@ in
>            NOTE: this will override default listening on all local addresses and port 22.
>            NOTE: setting this option won't automatically enable given ports
>            in firewall configuration.
> +          NOTE: If the IP address is not available at boot time, the following has
> +          to be added to make sure sshd will wait for dhcp configuration:
> +              systemd.services.sshd.wants = [ "network-online.target" ];
> +              systemd.services.sshd.after = [ "network-online.target" ];

You probably want to wrap these in a codeblock


```suggestion
          ```nix
          systemd.services.sshd.wants = [ "network-online.target" ];
          systemd.services.sshd.after = [ "network-online.target" ];
          ```
```
