From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: init at 0.8.0
Date: Mon, 08 May 2023 05:57:05 +0000
Message-ID: <229259.rc1187051321@nixpkgs.nixlore.dev>
In-Reply-To: <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
References: <229259@nixpkgs.nixlore.dev> <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229259#discussion_r1187051321
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/killport/default.nix b/pkgs/tools/misc/killport/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-sPmHrq/VVSwgUczNdDkgx/+aSETjry4WJ6YfIeIrjGU=";
> +  };
> +
> +  cargoSha256 = "sha256-u5HJLBT8hYKaJQBFaJUb2yyQrmPsN6+P0mTH+iHDPu0=";
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";

```suggestion
  nativeBuildInputs = [ rustPlatform.bindgenHook ];
```
