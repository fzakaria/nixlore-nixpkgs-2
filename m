From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 09:05:20 +0000
Message-ID: <218575.c1465755920@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465755920
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried you shell, and it indeed fails.

Initially I assumed the issue was that elrlang 24 was not building with default openssl, ( as per title of this issue ). But you are trying to build erlang with incompatible version of openssl

You can see from build logs, 
``` 204 | OSSL_DEPRECATEDIN_3_0 int RSA_size(const RSA *rsa); ``` that elang 24.1.7 is not compatible with openssl 3

so, this is not an issue with nixpkgs

some options for you

1) migrate your project to latest erlangR24 
2) override erlagR24 until it works for you
3) find commit in nixpkgs when erlangR24 is right version then other dependencies should also be of the right version
