From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rustworkx: init at 0.12.1
Date: Tue, 04 Apr 2023 15:33:10 +0000
Message-ID: <222922.rc1157434331@nixpkgs.nixlore.dev>
In-Reply-To: <222922.rc1157345464@nixpkgs.nixlore.dev>
References: <222922@nixpkgs.nixlore.dev> <222922.rc1157345464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222922#discussion_r1157434331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools-rust ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  buildInputs = [ numpy ] ++ lib.optionals stdenv.isDarwin [ libiconv ];

For rust programs this does not really matter to much for C/C++ iconv also exists for bsd systems, so it should just be used as is.
