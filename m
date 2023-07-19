From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 19 Jul 2023 12:01:53 +0000
Message-ID: <244334.rc1267972839@nixpkgs.nixlore.dev>
In-Reply-To: <244334.patch.8a111db53390@nixpkgs.nixlore.dev>
References: <244334@nixpkgs.nixlore.dev> <244334.patch.8a111db53390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244334#discussion_r1267972839
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
> @@ -7,28 +7,27 @@
> [...]
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ curl Security ];
>  
>    nativeCheckInputs = [ nodejs ];
>  
> -  # other tests require it to be ran in the wasm-bindgen monorepo
> -  cargoTestFlags = [ "--test=interface-types" ];
> +  # all tests require it to be ran in the wasm-bindgen monorepo
> +  doCheck = false;

its a bit strange, there is at least 1 test that passes, but i cant figure out how to just run that one test,


in such cases, i guess disabling all tests is ok, just hope we revisit this again
