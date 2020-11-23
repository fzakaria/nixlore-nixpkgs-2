From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Mon, 23 Nov 2020 13:27:03 +0000
Message-ID: <104520.rc528701630@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#discussion_r528701630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/samba.nix b/nixos/tests/samba.nix
> @@ -5,34 +5,52 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
> -  # client# [    4.542997] mount[777]: sh: systemd-ask-password: command not found
> +    server_wsdd = { ... }: {
> +      services.samba-wsdd = {
> +        enable = true;
> +        interface = "eth1";
> +        workgroup = "WORKGROUP";
> +        hostname = "SERVER-WSDD";
> +        extraOptions = [ "--verbose" ];

We can drop this line
