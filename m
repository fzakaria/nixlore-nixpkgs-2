From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-template: 0.1.0 -> 0.1.1
Date: Sun, 11 Jul 2021 23:39:19 +0000
Message-ID: <129976.rc667552255@nixpkgs.nixlore.dev>
In-Reply-To: <129976.patch.70580fdab7f7@nixpkgs.nixlore.dev>
References: <129976@nixpkgs.nixlore.dev> <129976.patch.70580fdab7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129976#discussion_r667552255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-template/default.nix b/pkgs/tools/package-management/nix-template/default.nix
> @@ -1,17 +1,31 @@
> [...]
> +    sha256 = "sha256-A1b/fgSr27sfMDnTi4R3PUZfhAdLA5wUOd4yh9/4Bnk=";
>    };
>  
> -  cargoSha256 = "0hp31b5q4s6grkha2jz55945cbjkqdpvx1l8m49zv5prczhd7mz5";
> +  cargoSha256 = "sha256-resyY/moqLo4KWOKUvFJiOWealCmcEsLFgkN12slKN0=";
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optional stdenv.isDarwin Security;
```
