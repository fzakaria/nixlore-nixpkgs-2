From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Tue, 25 May 2021 02:50:16 +0000
Message-ID: <89178.rc638416316@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637533470@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637533470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r638416316
X-GitHub-Login: deviant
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

Probably, yes, but `may` is a sane default at the very least. Perhaps that should go in a separate PR, since this wasn't configurable from the start?
