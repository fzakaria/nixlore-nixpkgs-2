From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 2.0.3-543 -> 3.0.0-565
Date: Fri, 30 Dec 2022 11:31:03 +0000
Message-ID: <208321.rc1059352108@nixpkgs.nixlore.dev>
In-Reply-To: <208321.patch.97bcd45a07d2@nixpkgs.nixlore.dev>
References: <208321@nixpkgs.nixlore.dev> <208321.patch.97bcd45a07d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208321#discussion_r1059352108
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -67,28 +67,18 @@ stdenv.mkDerivation {
> [...]
> -    mkdir -p "$out/opt"
> -    cp -r "opt/"* $out/opt
> +    mkdir -p $out/bin
> +    cp -r opt $out/opt
> +    cp -r usr/share $out/share
> +    substituteInPlace $out/share/applications/qq.desktop \
> +      --replace "/opt" "$out/opt" \
> +      --replace "/usr/share" "$out/share"

Could you replace the binary with `$out/bin/qq`? The new desktop file points to the original binary, which doesn't have `wrapGAppsHook`, so it would crash when selecting a file.
