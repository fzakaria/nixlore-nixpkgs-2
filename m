From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 10:58:29 +0000
Message-ID: <243995.rc1266606268@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266591736@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266591736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266606268
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = lib.mdDoc ''
> +        Atomically update the host OS, container images, portable service
> +        images or other sources.
> +      '';
> +    };
> +
> +    transfers = lib.mkOption {
> +      type = with lib.types; attrsOf (attrsOf (attrsOf (oneOf [ str int bool ])));

I have a weak preference to keep it as a RFC-42 structural setting. Then we don't have to change the module if systemd ever introduces another section. If you have a strong preference, however, I'll gladly add the sections via a submodule.
