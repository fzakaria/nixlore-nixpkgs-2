From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Fri, 15 Apr 2022 16:13:31 +0000
Message-ID: <162082.rc851355845@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc851235769@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc851235769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r851355845
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/share/bloat
> +    cp -r templates $out/share/bloat/templates
> +    cp -r static $out/share/bloat/static
> +    sed \
> +      -e "s%=templates%=$out/share/bloat/templates%g" \
> +      -e "s%=static%=$out/share/bloat/static%g"       \
> +      < bloat.conf > $out/share/bloat/bloat.conf.example
> +  '';

There are multiple ways to know the path of a derivation. Though I don't expect people to actually use that file. It's there mostly because the makefile generates it too but with fixed paths, and to make it easier to run the server until I write a proper module.

Do you think I should remove it?
