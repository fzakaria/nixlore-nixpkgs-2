From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package php-with-extensions-7.3.25 be without phpize,and no php-dev package
Date: Mon, 17 May 2021 20:17:44 +0000
Message-ID: <110826.c842602442@nixpkgs.nixlore.dev>
In-Reply-To: <110826@nixpkgs.nixlore.dev>
References: <110826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110826#issuecomment-842602442
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Unfortunately, inheriting the `dev` output messes things up for packages depending on the wrapped `php`. See #84721.

@mjsir911 I'm not entirely sure I understand your use-case, but I think you should be able to build the configuration you want with `phpWithExtensions` and then pass that configuration to `php-config` using the `phpIni` attribute, if what you want is essentially a `php-config` wrapped the same way that `php` is. We could probably provide wrapped versions of the `dev` utilities as well - as you've noticed, there's no way to generate such a `dev` output with the current tooling.
