From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 14:12:15 +0000
Message-ID: <133431.rc815444997@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc805339569@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc805339569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r815444997
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -254,6 +254,19 @@ in
> [...]
> +          mkdir -p $out
> +          cp -ar ${prevStage.gcc-unwrapped}/* $out/
> +          chmod -R a+w $out/
> +          cp -a ${getLibc self}/lib/* $out/lib/
> +          chmod -R a-w $out/
> +        '';
> +      };
> +

The change seems to be a fix indeed, thanks!
