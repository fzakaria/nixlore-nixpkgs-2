From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Sun, 08 Aug 2021 19:04:26 +0000
Message-ID: <133151.rc684815808@nixpkgs.nixlore.dev>
In-Reply-To: <133151.rc684815342@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev> <133151.rc684815342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#discussion_r684815808
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
> @@ -34,6 +34,11 @@ mkYarnPackage rec {
>    };
>  
>    postInstall = ''
> +    unlink $out/libexec/vieb/deps/vieb/node_modules
> +    ln -s $out/libexec/vieb/node_modules $out/libexec/vieb/deps/vieb/node_modules
> +
> +    find $out/libexec/vieb/node_modules/7zip-bin -name 7za -exec ln -s -f ${p7zip}/bin/7z {} ';'

Oops, sorry about that. Just fixed it.
