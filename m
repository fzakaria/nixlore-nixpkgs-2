From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 21:29:50 +0000
Message-ID: <178180.rc901017661@nixpkgs.nixlore.dev>
In-Reply-To: <178180.rc901008518@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.rc901008518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901017661
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh b/pkgs/development/interpreters/lua-5/hooks/luarocks-move-data.sh
> @@ -0,0 +1,15 @@
> [...]
> +    if [ -d "$out/$rocksSubdir" ]; then
> +        cp -rfv "$out/$rocksSubdir/$pname/$version/." "$out"
> +    fi
> +
> +    echo "Finished executing luarocksMoveDataHook"
> +}
> +
> +echo "Using luarocksMoveDataHook"

this is one of the tricky part so I wanted it to stand out:
- there is no way to tell luarocks to install "data" in the root folder 
- it is easy to plug in only for vim plugins and makes it clear it only concerns these plugins
