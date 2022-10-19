From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-lambda: init at 0.11.2
Date: Wed, 19 Oct 2022 05:33:40 +0000
Message-ID: <196701.rc998958587@nixpkgs.nixlore.dev>
In-Reply-To: <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
References: <196701@nixpkgs.nixlore.dev> <196701.patch.4f9179c1f6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196701#discussion_r998958587
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-oSqoSvv8IiChtduQQA31wItHcsnRBAQgOCrQN4sjcx8=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/cargo-lambda --prefix PATH : ${lib.makeBinPath [ cargo-watch ]}

`cargo-watch` is a runtime dependency of  `cargo-lambda`. By ensuring that cargo-watch is available, it will not try and download `cargo-watch` automatically at runtime.
