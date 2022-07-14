From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Thu, 14 Jul 2022 18:14:49 +0000
Message-ID: <181302.rc921445347@nixpkgs.nixlore.dev>
In-Reply-To: <181302.rc921441822@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev> <181302.rc921441822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#discussion_r921445347
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -63,7 +65,7 @@ stdenv.mkDerivation rec {
>      installShellCompletion --cmd luarocks --zsh <($out/bin/luarocks completion zsh)
>    '';
> 
> -  propagatedBuildInputs = [ zip unzip cmake ];
> +  propagatedNativeBuildInputs = [ zip unzip cmake ];

i don't know,  they were added in https://github.com/NixOS/nixpkgs/pull/54454 also out of scope of this pr
