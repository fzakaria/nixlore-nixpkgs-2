From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 11 May 2021 09:58:52 +0000
Message-ID: <122561.rc630026045@nixpkgs.nixlore.dev>
In-Reply-To: <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev> <122561.patch.f3379482072d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#discussion_r630026045
X-GitHub-Login: SuperSandro2000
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

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    Security
  ];
```

Did you check if Security is actually required?
