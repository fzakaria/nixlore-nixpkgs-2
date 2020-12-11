From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: wrong permssions for .well-known/acme-challenge/* / 403
Date: Fri, 11 Dec 2020 22:28:41 +0000
Message-ID: <106603.c743460443@nixpkgs.nixlore.dev>
In-Reply-To: <106603@nixpkgs.nixlore.dev>
References: <106603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106603#issuecomment-743460443
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have two options to resolve this:

1. Add the lighttpd user to the acme group in your config
2. Set the group of your cert(s) to the lighttpd group. [This is what Apache HTTPD does](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix#L660)
