From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] techmino: init at 0.17.16
Date: Wed, 05 Jun 2024 20:29:03 +0000
Message-ID: <225445.rc1628395482@nixpkgs.nixlore.dev>
In-Reply-To: <225445.patch.519f9959a5ef@nixpkgs.nixlore.dev>
References: <225445@nixpkgs.nixlore.dev> <225445.patch.519f9959a5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225445#discussion_r1628395482
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/techmino/package.nix b/pkgs/by-name/te/techmino/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    makeWrapper ${love}/bin/love $out/bin/techmino \
> +      --add-flags $out/share/games/lovegames/techmino.love \
> +      --suffix LUA_CPATH : ${ccloader}/lib/lua/${luajit.luaversion}/CCLoader.so
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +  '';
> +

```suggestion

  passthru = {
    inherit libcoldclear ccloader;
  };

```
