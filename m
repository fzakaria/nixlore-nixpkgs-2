From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Fri, 28 May 2021 14:47:08 +0000
Message-ID: <89178.rc641608238@nixpkgs.nixlore.dev>
In-Reply-To: <89178.rc637533470@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.rc637533470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r641608238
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

@dotlambda Only because TLS is disabled by default. When using it, "may" is the level they tell you to use: http://www.postfix.org/TLS_README.html#server_enable

> Explicitly switch it on with "smtpd_tls_security_level = may".

The only other options are "none", and "encrypt". For "encrypt", it has the following to say:

> According to RFC 2487 this MUST NOT be applied in case of a publicly-referenced SMTP server. Instead, this option should be used only on dedicated servers.

Per RFC 2487, a "publicly-referenced SMTP server" is:

> A publicly-referenced SMTP server MUST NOT require use of the
> STARTTLS extension in order to deliver mail locally. This rule
> prevents the STARTTLS extension from damaging the interoperability of
> the Internet's SMTP infrastructure. A publicly-referenced SMTP server
> is an SMTP server which runs on port 25 of an Internet host listed in
> the MX record (or A record if an MX record is not present) for the
> domain name on the right hand side of an Internet mail address.

In other words, unless you're running Postfix for an intranet, you almost certainly want to use "may" here.
