From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix path to opensc-pkcs11 shared lib
Date: Wed, 26 Jan 2022 18:57:11 +0000
Message-ID: <156889.c1022496975@nixpkgs.nixlore.dev>
In-Reply-To: <156889@nixpkgs.nixlore.dev>
References: <156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156889#issuecomment-1022496975
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about removing the `withPkcs11` argument and instead replacing it with something like `opensc != null`, since with your code setting `opensc` to `null` and `withPkcs11` to `false` would no longer work properly. Alternatively you could add the make flag only if `withPkcs11` is `true`.
