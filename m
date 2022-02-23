From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 11:51:07 +0000
Message-ID: <161221.rc812813282@nixpkgs.nixlore.dev>
In-Reply-To: <161221.rc812780114@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.rc812780114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812813282
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libX11
> +    stdenv.cc.cc

Yes. When I remove it then package doesn't build. It writes 
``
autoPatchelfHook could not satisfy dependency libstdc++.so.6 wanted by /nix/store/2n7ggq69xfbcbg5lgzcfb1kchiz9wjgd-Unigine_Heaven-4.0/bin/libQtGuiUnigine_x64.so.4
``
