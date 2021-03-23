From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.7.0 -> 0.9.1
Date: Tue, 23 Mar 2021 02:13:51 +0000
Message-ID: <117097.rc599196973@nixpkgs.nixlore.dev>
In-Reply-To: <117097.patch.e46f1a6f6566@nixpkgs.nixlore.dev>
References: <117097@nixpkgs.nixlore.dev> <117097.patch.e46f1a6f6566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117097#discussion_r599196973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
> @@ -1,22 +1,30 @@
> [...]
>  
> -  cargoSha256 = "02fgqys9qf0jzs2n230pyj151v6xbm6wm2rd9qm5gsib6zaq7gfa";
> +  cargoSha256 = "dXo1+QvCW3CWN2OhsqGh2Q1xet6cmi2xVy1Xk7s1YR8=";
>  
> -  buildInputs = lib.optional stdenv.isDarwin Security;
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin Security;

```suggestion
  buildInputs = if stdenv.isDarwin then [ Security libiconv ] else [ openssl ];
```
