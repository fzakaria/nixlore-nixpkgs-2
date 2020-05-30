From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sat, 30 May 2020 12:42:20 +0000
Message-ID: <89178.c636325903@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-636325903
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti the usage of client certificates is a quite rare usecase like in the browser. Normally the server present a certificates and the client checks if he's trusting it.

> Do not configure client certificates unless you must present client TLS certificates to one or more servers. Client certificates are not usually needed, and can cause problems in configurations that work well without them.
http://www.postfix.org/postconf.5.html#smtp_tls_cert_file

Basically this PR improves the situation by enabling opertunistic tls for client connections (when postfix connects to other mails servers for delivery).
