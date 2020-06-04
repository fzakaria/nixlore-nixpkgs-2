From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust `wasm32-unknown-unknown` backend
Date: Thu, 04 Jun 2020 03:31:29 +0000
Message-ID: <89426.c638581311@nixpkgs.nixlore.dev>
In-Reply-To: <89426@nixpkgs.nixlore.dev>
References: <89426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89426#issuecomment-638581311
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar  It's not sufficient:

```
$ nix-shell -p wasm-pack rustc cargo --command 'wasm-pack build --target web --out-name wasm'
[INFO]: Checking for the Wasm target...
Error: wasm32-unknown-unknown target not found in sysroot: "/nix/store/alpdmy515slaacnfnk42696ixrnfjr1s-rustc-1.41.0"

Used rustc from the following path: "/nix/store/alpdmy515slaacnfnk42696ixrnfjr1s-rustc-1.41.0/bin/rustc"
It looks like Rustup is not being used. For non-Rustup setups, the wasm32-unknown-unknown target needs to be installed manually. See https://rustwasm.github.io/wasm-pack/book/prerequisites/non-rustup-setups.html on how to do this.
```
