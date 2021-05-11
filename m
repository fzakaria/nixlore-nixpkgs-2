From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 11 May 2021 10:07:26 +0000
Message-ID: <122561.rc630031729@nixpkgs.nixlore.dev>
In-Reply-To: <122561.rc630026045@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.rc630026045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r630031729
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix b/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    lib.optionals stdenv.isLinux [ patchelfPatch ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    openssl
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    Security
> +  ]);

Fixed! `Security` is required.
