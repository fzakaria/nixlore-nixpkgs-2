From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobile-broadband-provider-info: fix build
Date: Sun, 21 Mar 2021 14:30:00 +0000
Message-ID: <117122.rc598288254@nixpkgs.nixlore.dev>
In-Reply-To: <117122.patch.ae69d80842bc@nixpkgs.nixlore.dev>
References: <117122@nixpkgs.nixlore.dev> <117122.patch.ae69d80842bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117122#discussion_r598288254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/mobile-broadband-provider-info/default.nix b/pkgs/data/misc/mobile-broadband-provider-info/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1g9x2i4xjm2sagaha07n9psacbylrwfrmfqkp17gjwhpyi6w0zqd";
>    };
>  
> +  nativeBuildInputs = [ (lib.getBin libxslt) ];

Just `libxslt` should be enough. And could you add a comment why it is needed?

```suggestion
  nativeBuildInputs = [
    # For xsltproc used for xyz.
    libxslt
  ];
```
