From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 13:11:40 +0000
Message-ID: <126289.rc706836100@nixpkgs.nixlore.dev>
In-Reply-To: <126289.rc648924314@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.rc648924314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706836100
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -673,6 +673,7 @@ in
>        services.mail.sendmailSetuidWrapper = mkIf config.services.postfix.setSendmail {
>          program = "sendmail";
>          source = "${pkgs.postfix}/bin/sendmail";
> +        owner = "nobody";

cc @globin @dotlambda @lewo postfix maintainers: what owner should /run/wrappers/bin/sendmail have? As well as the other wrappers below
