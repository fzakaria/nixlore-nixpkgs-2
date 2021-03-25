From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crypto-org-wallet: init at version 0.1.1
Date: Thu, 25 Mar 2021 02:10:29 +0000
Message-ID: <117497.rc600992815@nixpkgs.nixlore.dev>
In-Reply-To: <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
References: <117497@nixpkgs.nixlore.dev> <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117497#discussion_r600992815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/crypto-org-wallet.nix b/pkgs/applications/blockchains/crypto-org-wallet.nix
> @@ -0,0 +1,34 @@
> [...]
> +      "https://github.com/crypto-com/${pname}/releases/download/v${version}/${name}-x86_64.AppImage";
> +    sha256 = "1v66hzikpww5mw563i16v9hp6320cxpyydigm6div7jbmw6n326h";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in appimageTools.wrapType2 rec {
> +  inherit name src;
> +

```suggestion
  inherit name src;

  nativeBuildInputs = [ imagemagick ];

```
