From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 01:45:29 +0000
Message-ID: <244907.rc1271368183@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271367423@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271367423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271368183
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  # Interface
> +  options = {
> +    boot.loaderId = mkOption {
> +      type = types.str;
> +      default = foldEnabledBootloaders (builder: previousId: "${previousId}.${builder.id}") "";
> +      defaultText = ''foldEnabledBootloaders (builder: previousId: "''${previousId}-''${builder.id}") ""'';

Thank you!
