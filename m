From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add option failDelay
Date: Mon, 07 Nov 2022 11:00:58 +0000
Message-ID: <186628.rc1015285477@nixpkgs.nixlore.dev>
In-Reply-To: <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
References: <186628@nixpkgs.nixlore.dev> <186628.patch.ab0ae8f5e11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186628#discussion_r1015285477
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -533,6 +552,9 @@ let
>                optionalString cfg.gnupg.enable ''
>                  auth optional ${pkgs.pam_gnupg}/lib/security/pam_gnupg.so ${optionalString cfg.gnupg.storeOnly " store-only"}
>                '' +
> +              optionalString cfg.failDelay.enable ''
> +                auth optional ${pkgs.pam}/lib/security/pam_faildelay.so delay=${cfg.failDelay.delay}

Did not test, shall we use `${toString cfg.failDelay.delay}`?
