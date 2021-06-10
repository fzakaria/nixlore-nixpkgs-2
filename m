From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Thu, 10 Jun 2021 07:32:24 +0000
Message-ID: <126289.rc648924314@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r648924314
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -673,6 +673,7 @@ in
>        services.mail.sendmailSetuidWrapper = mkIf config.services.postfix.setSendmail {
>          program = "sendmail";
>          source = "${pkgs.postfix}/bin/sendmail";
> +        owner = "nobody";

Same thing here with all of these.
