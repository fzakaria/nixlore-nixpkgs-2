From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Tue, 24 Aug 2021 08:46:35 +0000
Message-ID: <133763.rc694647847@nixpkgs.nixlore.dev>
In-Reply-To: <133763.rc688491008@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.rc688491008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r694647847
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/deps.nix b/pkgs/tools/networking/wireguard-go/deps.nix
> @@ -43,6 +57,1748 @@
>        url = "https://go.googlesource.com/tools";
>        rev = "90fa682c2a6e";
>        sha256 = "03ic2xsy51jw9749wl7gszdbz99iijbd2bckgygl6cm9w5m364ak";
> +      moduleDir = "";
> +    };
> +  }
> +    {
> +    goPackagePath = "bazil.org/fuse";

The netstack go.mod is source-only, and is not part of the wireguard-go binary at all. As such, it shouldn't have its deps listed in deps.nix.
