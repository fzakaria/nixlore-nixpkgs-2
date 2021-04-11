From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: fix building on Apple Silicon
Date: Sun, 11 Apr 2021 15:00:55 +0000
Message-ID: <119133.rc611201453@nixpkgs.nixlore.dev>
In-Reply-To: <119133.patch.9c76b1793323@nixpkgs.nixlore.dev>
References: <119133@nixpkgs.nixlore.dev> <119133.patch.9c76b1793323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119133#discussion_r611201453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/5.7.x.nix b/pkgs/servers/sql/mysql/5.7.x.nix
> @@ -21,7 +21,7 @@ self = stdenv.mkDerivation rec {
>      export PATH=$PATH:$TMPDIR
>    '';
>  
> -  nativeBuildInputs = [ cmake bison pkg-config rpcsvc-proto ];
> +  nativeBuildInputs = [ bison cmake pkg-config ] ++ lib.optional (!stdenv.isDarwin) rpcsvc-proto;

```suggestion
  nativeBuildInputs = [ bison cmake pkg-config ]
    ++ lib.optionals (!stdenv.isDarwin) [ rpcsvc-proto ];
```
