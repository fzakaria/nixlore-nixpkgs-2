From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 15:22:08 +0000
Message-ID: <181339.rc926817635@nixpkgs.nixlore.dev>
In-Reply-To: <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r926817635
X-GitHub-Login: K900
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

Does it really need to go into that location?
