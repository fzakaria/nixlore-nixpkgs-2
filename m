From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Wed, 26 Jul 2023 07:43:08 +0000
Message-ID: <245185.c1651153339@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1651153339
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I think the certs should be read from the keychain: certs should be provided by the system, that's why they're read from the running system instead of treated as a build input, but because of how we're reading them in nixpkgs it's very easy for users using nix as an environment manager to provide them in nix shells via cacert and pin old versions of them.
