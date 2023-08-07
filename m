From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pagefind: init at 1.0.3
Date: Mon, 07 Aug 2023 22:05:51 +0000
Message-ID: <247773.rc1286420421@nixpkgs.nixlore.dev>
In-Reply-To: <247773.rc1286413064@nixpkgs.nixlore.dev>
References: <247773@nixpkgs.nixlore.dev> <247773.rc1286413064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247773#discussion_r1286420421
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  # more rustc versions to the cache should the fixes diverge
> +  rustc-wasm = callPackage ./../../../servers/ldap/lldap/rustc-wasm.nix { };
> +
> +  wasm-bindgen-84 = wasm-bindgen-cli.override {
> +    version = "0.2.84";
> +    hash = "sha256-0rK+Yx4/Jy44Fw5VwJ3tG243ZsyOIBBehYU54XP/JGk=";
> +    cargoHash = "sha256-vcpxcRlW1OKoD64owFF6mkxSqmNrvY+y3Ckn5UwEQ50=";
> +  };

Intuitively i would agree, but updating hashes in fetchers is a chore, and `.override` was enabled here: https://github.com/NixOS/nixpkgs/commit/b6910512a0789390af9db312ee8f08665bd662ab
