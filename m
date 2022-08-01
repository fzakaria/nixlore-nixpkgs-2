From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 22:55:15 +0000
Message-ID: <184586.rc934978071@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc934944200@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc934944200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934978071
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +        Which SFTPGo package to use.
> +      '';
> +    };
> +
> +    extraArgs = mkOption {
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc ''

our plan was to add that rule to the documentation once all options were converted, add a nice error message to the manual build for cases where it was forgotten, and keep that in place for a major. if things work out 22.11 would release with mdDoc only, 23.05 would remove it again. in unstable we'd want at least a month between adding enforcement and dropping it again, and considering that we still have no agreement on which markdown processor to use for the manual that doesn't seem like a very tight schedule.
