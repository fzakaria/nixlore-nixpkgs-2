From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 03:35:34 +0000
Message-ID: <255547.rc1351346053@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350426243@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350426243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1351346053
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -470,90 +558,108 @@ let
> [...]
> +          (let oath = config.security.pam.oath; in { name = "oath"; enable = cfg.oathAuth; control = "requisite"; modulePath = "${pkgs.oath-toolkit}/lib/security/pam_oath.so"; settings = {
> +            inherit (oath) window digits;
> +            usersfile = oath.usersFile;
> +          }; })
> +          (let yubi = config.security.pam.yubico; in { name = "yubico"; enable = cfg.yubicoAuth; control = yubi.control; modulePath = "${pkgs.yubico-pam}/lib/security/pam_yubico.so"; settings = {
> +            inherit (yubi) mode debug;
> +            chalresp_path = yubi.challengeResponsePath;
> +            id = if yubi.mode == "client" then yubi.id else null;

Fixed in 930937de8343b966553685c576deb83408dd6c37.
