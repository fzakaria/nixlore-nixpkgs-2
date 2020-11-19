From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Thu, 19 Nov 2020 17:03:11 +0000
Message-ID: <96763.c730509411@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-730509411
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit adds an option to replace libnssckbi with the p11-kit-trust[1](https://p11-glue.github.io/p11-glue/p11-kit/manual/trust-nss.html) module. It makes all NSS application (like Firefox, Chromium, etc.) use the system trust store (/etc/ssl/certs/ in NixOS) and other PKCS#11 modules without ad-hoc configuration. Enabling the option will additionally generate a p11-kit compatible
> module of the Mozilla CA bundle.

What was the situation before that? Did all the applications linking to NSS use the bundled trust store that came with NSS? I still wonder if there wouldn't be a better way to deal with this but I fear NSS doesn't really care much about system wide certs.
