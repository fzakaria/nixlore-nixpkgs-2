From: "jneem" <jneem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 26 Jul 2023 19:23:13 +0000
Message-ID: <232070.c1652361950@nixpkgs.nixlore.dev>
In-Reply-To: <232070@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#issuecomment-1652361950
X-GitHub-Login: jneem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think it would still be better to provide multiple wasm-bindgen versions, for two reasons:

- If we have only a single version in nixpkgs, we will need to patch the `Cargo.lock` of every rust package that uses `wasm-bindgen`. It would be much easier if we could just copy the upstream `Cargo.lock`s (which is currently the case for lldap, according to [this](https://github.com/NixOS/nixpkgs/blob/96f7ceb7b980489b79e9cc084bdb4b9481d421a6/pkgs/servers/ldap/lldap/default.nix#L52)) and then use whichever version of `wasm-bindgen-cli` is needed.
- having multiple versions is useful for devshells because then nixpkgs can be used to provide whichever version is needed
