From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package php-with-extensions-7.3.25 be without phpize,and no php-dev package
Date: Mon, 17 May 2021 21:31:02 +0000
Message-ID: <110826.c842654815@nixpkgs.nixlore.dev>
In-Reply-To: <110826@nixpkgs.nixlore.dev>
References: <110826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110826#issuecomment-842654815
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the response @talyz!

> @etu Unfortunately, inheriting the dev output messes things up for packages depending on the wrapped php. See #84721.

This issue is actually closely related with that one, since the problem is coming down to the fact that the "dev" output doesn't inherit the extensions' configuration.

> @mjsir911 I'm not entirely sure I understand your use-case

My use case is I want to build a php extension (my own [php-git](https://github.com/mjsir911/php-git)) which depends on the `tokenizer` extension being included during build time for generating stubs.

`./configure` is getting the php binary from `php-config --php-binary`, & other files/directories pointing to the same original php without extensions tree.

wrapping it in the same way won't work because `wrapProgram` changes the environment, & `php-config` is returning absolute paths to unconfigured php.

> We could probably provide wrapped versions of the dev utilities as well - as you've noticed, there's no way to generate such a dev output with the current tooling.

This is what I've been trying to get towards. Would the way to go about this be something like `substituteAll` or `substituteAllFiles` substituting `php-config` paths with the updated php root equivalents?
