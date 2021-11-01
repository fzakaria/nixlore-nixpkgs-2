From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Mon, 01 Nov 2021 14:55:21 +0000
Message-ID: <135778.rc740276756@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc713319705@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc713319705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r740276756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "apollographql";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0vmm35b9d7xw160pn797z78vj8jaav0qb6dw7n4ld8ssj076dsrh";
> +  };
> +
> +  nativeBuildInputs = [ perl pkg-config ];
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;


You need the following in the top-level entry.
```
inherit (darwin.apple_sdk.frameworks) Security;
```
