From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Thu, 21 Oct 2021 20:52:38 +0000
Message-ID: <141240.r786139104@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#pullrequestreview-786139104
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> - Run OpenLDAP in foreground

I don't think this is a good idea, for reasons mentioned inline.

> - Change the default config directory to /var/lib/openldap/slapd.d

Why this change? Generally, system configuration lives in `/etc`, and this seems like system configuration...

> - Use systemd's StateDirectory to create configuration dir (if it is the default config dir), and database dirs (if they are located under /var/lib/openldap)

Makes sense for database dirs, but I'm not sure about the configuration dir. See inline comment as well.

> - Forbid setting declarativeContents for database whos directory is not under /var/lib/openldap to avoid accidentally rm -rf of the whole directory
> - Run both the prestart script and slapd as unprivileged user instead of root

I like these, these are good improvements.
