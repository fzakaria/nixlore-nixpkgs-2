From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Tue, 16 Jun 2020 19:07:58 +0000
Message-ID: <89178.c644956878@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-644956878
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional information why that configuration is set to "off" by default:
> To receive a remote SMTP client certificate, the Postfix SMTP server must explicitly ask for one (any contents of $smtpd_tls_CAfile are also sent to the client as a hint for choosing a certificate from a suitable CA). Unfortunately, Netscape clients will either complain if no matching client certificate is available or will offer the user client a list of certificates to choose from. Additionally some MTAs (notably some versions of qmail) are unable to complete TLS negotiation when client certificates are requested, and abort the SMTP session. So this option is "off" by default.

see http://www.postfix.org/TLS_README.html
