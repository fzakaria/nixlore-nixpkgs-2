From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sun, 07 Feb 2021 17:32:40 +0000
Message-ID: <112110.rc571650915@nixpkgs.nixlore.dev>
In-Reply-To: <112110.rc571650594@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.rc571650594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571650915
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

The other package was never updated since added to nixpkgs in 2015. I don't think it has a lot of users and hence naming it ht. If you disagree with me, you could still create a symlink from ht to ht-rs. This would allow to access both executables if they end up in the same profile.
