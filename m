From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Mon, 11 Mar 2024 11:10:05 +0000
Message-ID: <194957.rc1519545874@nixpkgs.nixlore.dev>
In-Reply-To: <194957.patch.affd28f5393b@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.patch.affd28f5393b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1519545874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      pycrypto
> +      pbkdf2
> +      pillow
> +      gnureadline
> +    ]))
> +  ] ++ lib.optionals stdenv.isDarwin [ PCSC ];
> +
> +  configureFlags = [ ] ++ lib.optional stdenv.isDarwin "--enable-infoplist";

```suggestion
  configureFlags = lib.optional stdenv.isDarwin "--enable-infoplist";
```
lib.optional returns an empty list when the condition is false
