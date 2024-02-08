From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 07:32:15 +0000
Message-ID: <244907.rc1482516393@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271367699@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271367699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1482516393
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

> maybe the solution is to always ask users to explicitly set false or true for their models?

that would be much nicer from an interface POV, but this pr has been open long enough now that we should probably class it as future work instead and just get things going first
