From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Tue, 25 May 2021 07:51:09 +0000
Message-ID: <89178.rc638541767@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637533470@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637533470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r638541767
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -771,18 +767,13 @@ in
> [...]
> -
> -        smtp_use_tls = true;
> -
> -        smtpd_tls_CAfile = cfg.sslCACert;
> -        smtpd_tls_cert_file = cfg.sslCert;
> -        smtpd_tls_key_file = cfg.sslKey;
> -
> -        smtpd_use_tls = true;

"may" is a sane default, but not the upstream one. So I would be hesitant to make it the default in NixOS.
If @asbachb wants to add a commit adding such an option, I don't see a need for a separate PR. Otherwise, I'll make a PR with the change.
