From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.7.0 -> 0.7.3
Date: Tue, 09 Aug 2022 11:53:12 +0000
Message-ID: <185770.rc941244747@nixpkgs.nixlore.dev>
In-Reply-To: <185770.patch.654192bd6315@nixpkgs.nixlore.dev>
References: <185770@nixpkgs.nixlore.dev> <185770.patch.654192bd6315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185770#discussion_r941244747
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -1,23 +1,37 @@
> [...]
> +    perl
> +    pkg-config
> +  ];
> +
> +  checkFeatures = [
> +    "k2v"
> +    "kubernetes-discovery"
> +  ];

```suggestion
  nativeBuildInputs = [ protobuf pkg-config ];

  buildInputs = [
    openssl
  ] ++ lib.optional stdenv.isDarwin Security;

  OPENSSL_NO_VENDOR = true;

  buildFeatures = [
    "kubernetes-discovery"
  ];

  checkFeatures = [
    "k2v"
    "kubernetes-discovery"
  ];

  passthru = {
    # upstream forgot to bump version
    tests.version = testers.testVersion { package = garage; version = "0.7.0"; };
  };
```
