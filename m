From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 15:19:57 +0000
Message-ID: <149102.rc764963463@nixpkgs.nixlore.dev>
In-Reply-To: <149102.rc764494173@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.rc764494173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r764963463
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    systemd =
> +      let workDir = "/run/dave";
> +      in
> +      {
> +        services.dave = {
> +          description = "dave - The simple webdav server";
> +          after = [ "syslog.target" "network.target" "sysinit.target" ];

A quick google suggests `syslog.target` is deprecated and maybe should be removed tree wide. As for `sysinit.target` [I think you are right?](https://svgur.com/i/ccf.svg) :dizzy_face:
