From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Mon, 14 Jun 2021 10:02:16 +0000
Message-ID: <98050.c860561501@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-860561501
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] I think this behavior might be expected. mDNS resolution with Avahi uses NSS, while resolvectl only goes through systemd-resolved, which doesn't do mDNS resolution with your config.

Yes, this is to be expected - avahi goes via nss, and networkd also provides a nss module.

`ping othermachine[.local]` will query nss modules configured in nsswitch.conf and should work.
