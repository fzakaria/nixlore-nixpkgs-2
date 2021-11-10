From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Wed, 10 Nov 2021 00:06:35 +0000
Message-ID: <144668.rc746145233@nixpkgs.nixlore.dev>
In-Reply-To: <144668.rc746100207@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev> <144668.rc746100207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668#discussion_r746145233
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
> @@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/myint/perceptualdiff";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ uri-canva ];
> -    platforms = platforms.x86;
> +    platforms = platforms.x86 ++ ["aarch64-linux"];

The release is from 5 years ago, before `aarch64-darwin` was even announced, so I don't think it was ever supposed to work as far as upstream is concerned. I personally didn't expect it to work when I first added the derivation.
