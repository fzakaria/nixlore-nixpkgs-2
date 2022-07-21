From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 15:33:13 +0000
Message-ID: <181339.rc926831805@nixpkgs.nixlore.dev>
In-Reply-To: <181339.rc926817635@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.rc926817635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r926831805
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxx-rs/default.nix b/pkgs/development/libraries/cxx-rs/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  outputs = [ "out" "doc" "dev" ];
> +
> +  postInstall = ''
> +    mkdir -p $doc
> +    cp -r ./target/doc/* $doc
> +
> +    mkdir -p $dev/include/rust
> +    install -D -m 0644 ./include/cxx.h $dev/include/rust

Various [examples](https://cxx.rs/tutorial.html?highlight=rust%2Fcxx.#shared-data-structures) in the documentation refer to that path:

https://user-images.githubusercontent.com/543423/180253763-22b65041-3dfa-4615-9341-7e6d4bfad756.png

I am open to suggestions for a different path, as I don't know of a more appropriate one.
