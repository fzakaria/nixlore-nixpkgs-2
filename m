From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sun, 07 Feb 2021 17:29:44 +0000
Message-ID: <112110.rc571650594@nixpkgs.nixlore.dev>
In-Reply-To: <112110@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571650594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rs/default.nix b/pkgs/tools/networking/ht-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-vx619B1Bv9yiGeL338PzzNyXAL0uj6eWzaaR3g4zvFo=";
> +
> +  buildInputs = [ ] ++ lib.optional stdenv.isDarwin Security;
> +
> +  postInstall = ''
> +    mv $out/bin/ht $out/bin/ht-rs

Should we really also rename the binary? Is upstream or any downstream distribution doing the same? How likely is it to have boot binaries in the same package? The issue with that is that it might break compatibility issues in case some other package depends on the binary named `ht`.
