From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-card-tools: init at 0.0.12
Date: Fri, 29 Jul 2022 05:06:03 +0000
Message-ID: <183578.rc932871339@nixpkgs.nixlore.dev>
In-Reply-To: <183578.patch.4024ac355868@nixpkgs.nixlore.dev>
References: <183578@nixpkgs.nixlore.dev> <183578.patch.4024ac355868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183578#discussion_r932871339
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/openpgp-card-tools/default.nix b/pkgs/tools/security/openpgp-card-tools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-3OKOMe7Uj+8qpzfu0DzqwIGa/QJ0YoKczPN9W8HXJZU=";
> +  };
> +
> +  cargoHash = "sha256-gq17BXorXrlJx4zlvLuOT8XGUCqZXFDSxgs/Fv9dChk=";
> +
> +  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
> +  buildInputs = [ pcsclite nettle ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.PCSC ];

Please pass in PCSC via an argument to `callPackage`, see how other packages do it in all-packages for an example.

```suggestion
    ++ lib.optionals stdenv.isDarwin [ PCSC ];
```
