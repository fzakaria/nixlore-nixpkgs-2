From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sun, 07 Feb 2021 18:27:20 +0000
Message-ID: <112110.rc571662281@nixpkgs.nixlore.dev>
In-Reply-To: <112110.rc571661582@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.rc571661582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571662281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rust/default.nix b/pkgs/tools/networking/ht-rust/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "cr/iavCRdFYwVR6Iemm1hLKqd0OFG1iDmxpQ9fiwOmU=";
> +  };
> +
> +  cargoSha256 = "uB23/9AjPwCwf9ljE8ai7zJQZqE0SoBPzRqqBOXa9QA=";
> +
> +  buildInputs = [ ] ++ lib.optional stdenv.isDarwin Security;
> +
> +  # Symlink to avoid conflict with pre-existing ht package

Yes and no. Usually our nix profiles will ignore conflicts and prefer one package. Users can give packages however priority using `lib.hiPrio`. Using something like `lib.hiPrio ht` and `ht-rust` would allow to use both executables at the same time via ht-rust and ht
