From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nym: 0.10.0 -> 0.11.0
Date: Wed, 21 Jul 2021 23:37:58 +0000
Message-ID: <130994.rc674412823@nixpkgs.nixlore.dev>
In-Reply-To: <130994.patch.7fe9411a1ba6@nixpkgs.nixlore.dev>
References: <130994@nixpkgs.nixlore.dev> <130994.patch.7fe9411a1ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130994#discussion_r674412823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nym/default.nix b/pkgs/applications/networking/nym/default.nix
> @@ -10,22 +10,22 @@
> [...]
> +  cargoSha256 = "0xwa114fs4h6y2a3nrl2dp0rv0k336xy9y330g9yix4g34qmrynq";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
>  
> -  patches = [ ./ignore-networking-tests.patch ];
> +  patches = [ ./ignore-networking-tests.patch ./ignore-upgrade-tests.patch ];

```suggestion
  patches = [
    ./ignore-networking-tests.patch
    ./ignore-upgrade-tests.patch
  ];
```
I think both patches can be converted to checkFlags.
