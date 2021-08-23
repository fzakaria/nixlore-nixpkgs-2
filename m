From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Mon, 23 Aug 2021 09:08:59 +0000
Message-ID: <135182.rc693796547@nixpkgs.nixlore.dev>
In-Reply-To: <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r693796547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,144 @@
> [...]
> +      serviceConfig = {
> +        User = "distcc";
> +        Group = "distcc";
> +        # FIXME: I'd love to get rid of `--enable-tcp-insecure` here, but I'm
> +        # not sure how I'm supposed to get distccd to "accept" running a binary
> +        # (the compiler) that's outside of /usr/lib.
> +        ExecStart = pkgs.writeShellScript "start-distccd" ''
> +          export PATH="${pkgs.distccMasquerade}/bin"

Can we use systemd Enviroment variable for this?
