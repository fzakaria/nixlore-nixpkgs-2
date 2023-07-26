From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 26 Jul 2023 23:57:04 +0000
Message-ID: <232070.c1652699504@nixpkgs.nixlore.dev>
In-Reply-To: <232070@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#issuecomment-1652699504
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I think it would still be better to provide multiple wasm-bindgen versions, for two reasons:
> 
>     * If we have only a single version in nixpkgs, we will need to patch the `Cargo.lock` of every rust package that uses `wasm-bindgen`. It would be much easier if we could just copy the upstream `Cargo.lock`s (which is currently the case for lldap, according to [this](https://github.com/NixOS/nixpkgs/blob/96f7ceb7b980489b79e9cc084bdb4b9481d421a6/pkgs/servers/ldap/lldap/default.nix#L52)) and then use whichever version of `wasm-bindgen-cli` is needed.
> 
>     * having multiple versions is useful for devshells because then nixpkgs can be used to provide whichever version is needed

- usually multiple versions only added as last resort, eg true incompatibilities
- lldap doesn't depend on that specific version
- patching can coexist with Cargo.lock file copied from upstream repo ( eg `substituteAll` )  
- i don't object introducing multiple versions of wasm-bindgen-cli, it's all about balance of correctness and maintenance overhead 

in case for `lldap`, in my opinion there isn't enough to justify an extra version. If your main concern is ability to copy upstream Cargo.lock then its not an issue with `substituteAll` in `postPatch`
