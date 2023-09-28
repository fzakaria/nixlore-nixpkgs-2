From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Thu, 28 Sep 2023 22:45:30 +0000
Message-ID: <256090.rc1340727977@nixpkgs.nixlore.dev>
In-Reply-To: <256090.patch.716bde190c4b@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev> <256090.patch.716bde190c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#discussion_r1340727977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -576,6 +574,21 @@ in
> [...]
> +          (lport: "sshd -G -T -C lport=${toString lport} -f ${sshconf} > /dev/null")
> +          cfg.ports}
> +        ${concatMapStringsSep "\n"
> +          (la: "sshd -G -T -C laddr=${la.addr},lport=${toString la.port} -f ${sshconf} > /dev/null")
> +          cfg.listenAddresses}
> +        touch $out
> +      '')
> +    ];

A comment what we are checking here wouldn't have hurt.
