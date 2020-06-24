From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Wed, 24 Jun 2020 11:48:10 +0000
Message-ID: <91255.rc444836734@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc443264367@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc443264367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444836734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ] ++ libs;
> +
> +  src = fetchurl {
> +    url = "https://github.com/icsharpcode/AvaloniaILSpy/releases/download/v${version}/ILSpy-linux-x64-Release.zip";
> +    sha256 = "1p1fkdkpbcqj2q4n7y241lzx98w33vmh4n2gahw7lbrrg1p7rxxa";
> +  };
> +
> +  installPhase = ''

For `nixpkgs` generally build from source, since it is then linked correctly (avoids the `LD_LIBRARY_PATH` environment variable) and we can support platforms as they are added to NixOS. Additionally we can catch more NixOS-related issues of the package while building which often only show themselves when running in the case of prebuilt packages.

Overall the resulting packages are also cleaner and more transparent as to what is going on.

I understand it is more work and it often can be kind of tricky to get more obscure build systems to work with nix. If you don't want to rework it for NixOS, you can still use `callPackage` from your `configuration.nix` to use it on your system or [override your nixpkgs](https://nixos.org/nixpkgs/manual/#chap-overrides).
