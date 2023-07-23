From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 01:49:32 +0000
Message-ID: <244907.rc1271368487@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271367699@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271367699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271368487
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
> @@ -25,12 +30,6 @@ in
> [...]
> -    boot.loader = {
> -      grub.enable = mkDefault false;
> -      systemd-boot.enable = mkDefault false;
> -      supportsInitrdSecrets = mkDefault false;
> -    };
> -
> -    system.build.installBootLoader = cfg.installHook;
> +    boot.loader.external.supportsInitrdSecrets = mkDefault false;

if the option weren't already internal, yes. but since it is we'd rather steer away from that slowly; allowing reassignment here may give the impression that it'll be allowed for others as well when we really want folks to define their own loader implementation
