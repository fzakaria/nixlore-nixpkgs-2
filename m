From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 13 Feb 2022 14:01:14 +0000
Message-ID: <133431.rc805339569@nixpkgs.nixlore.dev>
In-Reply-To: <133431.patch.91fa7657d180@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.patch.91fa7657d180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r805339569
X-GitHub-Login: trofi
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

I encountered something similar in https://github.com/NixOS/nixpkgs/issues/158042 (when tried glibc-2.35 locally). I think the bug is in order or -L/-B options. I managed to get away with it by fixing cflags order: https://github.com/NixOS/nixpkgs/pull/158047
