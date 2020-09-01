From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: always restart service on failure
Date: Tue, 01 Sep 2020 00:13:28 +0000
Message-ID: <96769.c684114108@nixpkgs.nixlore.dev>
In-Reply-To: <96769@nixpkgs.nixlore.dev>
References: <96769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96769#issuecomment-684114108
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. So should we throw ~~an `ExecStartPre = "${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} --test";` in the `serviceConfig`~~ `${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} --test;` in at build time to go with this?

ping @NixOS/php in case anyone has any opinions.
