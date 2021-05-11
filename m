From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup-toolchain-install-master: init at 1.7.3
Date: Tue, 11 May 2021 09:50:58 +0000
Message-ID: <122558.rc630020576@nixpkgs.nixlore.dev>
In-Reply-To: <122558.patch.d9a4bb19b26c@nixpkgs.nixlore.dev>
References: <122558@nixpkgs.nixlore.dev> <122558.patch.d9a4bb19b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122558#discussion_r630020576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix b/pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    lib.optionals stdenv.isLinux [ patchelfPatch ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    openssl
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    CoreServices Security
> +  ]);

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    CoreServices Security
  ];
```
