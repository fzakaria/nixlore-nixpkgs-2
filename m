From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: allow hosting with apache httpd webserver
Date: Mon, 13 Jul 2020 15:36:31 +0000
Message-ID: <93070.c657632426@nixpkgs.nixlore.dev>
In-Reply-To: <93070@nixpkgs.nixlore.dev>
References: <93070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93070#issuecomment-657632426
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:

Apart from the fact that I don't consider this a bug, I'm against this proposal for the following reasons:

* Due to Nextcloud's installer and upgrade-instructions the module is already fairly complex and IMHO hard to understand for people without the necessary domain-knowledge only a few people have currently. Adding support for another webserver makes this even harder to maintain and to test.

* Apart from a few exceptions, the majority of modules in NixOS configuring a webserver are using nginx for that (one reason is the out-of-the-box support for ACME). If you prefer to use `httpd`, you can declare `services.nextcloud.nginx.enable = false;` and configure the webserver on your own.

Please note that this is just my personal opinion. If I get overruled by the other maintainers, I'm fine with this as well :)
