From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Sat, 09 Dec 2023 00:34:37 +0000
Message-ID: <243169.rc1421156376@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420875865@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420875865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421156376
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  options = {
> +    security.krb5 = {
> +      enable = mkEnableOption (mdDoc "building krb5.conf, configuration file for Kerberos V");
> +
> +      kerberos = mkPackageOption pkgs "krb5" {
> +        example = "heimdal";

I'm currently playing around with it a bit, and trying to patch the service module. These seem like two quite separate modules, where the server has it's entirely own config file, and does not even use `/etc/krb5.conf` (or at least so I think, still have yet to verify it properly).

I'm more inclined towards having a separate package option for the server, and let the config file format be the only thing the services have in common. It makes it easier to reason about when you are configuring the client and server in isolation. Not to mention the possibility of authenticating with an unrelated server for a machine that hosts another server.
