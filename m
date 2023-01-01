From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctpv: init at v1.0
Date: Sun, 01 Jan 2023 08:00:53 +0000
Message-ID: <208559.rc1059718524@nixpkgs.nixlore.dev>
In-Reply-To: <208559.patch.85574ba216e0@nixpkgs.nixlore.dev>
References: <208559@nixpkgs.nixlore.dev> <208559.patch.85574ba216e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208559#discussion_r1059718524
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/lf/ctpv.nix b/pkgs/applications/file-managers/lf/ctpv.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ffmpegthumbnailer ffmpeg
> +  ] ++ lib.optional waylandSupport [ chafa ]
> +    ++ lib.optional x11Support [ ueberzug ];
> +
> +  preBuild = ''
> +    substituteInPlace Makefile \
> +      --replace /usr/local $out
> +  '';

```suggestion
  makeFlags = [ "PREFIX=$(out)" ];
```
