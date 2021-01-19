From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 19 Jan 2021 01:24:57 +0000
Message-ID: <104003.rc559859929@nixpkgs.nixlore.dev>
In-Reply-To: <104003@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r559859929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/wrapped.nix b/pkgs/servers/etebase/wrapped.nix
> @@ -0,0 +1,18 @@
> [...]
> +} ''
> +  mkdir -p "$out/bin"
> +  cd "${etebase-server}/bin"
> +  for exe in *; do
> +    makeWrapper "${etebase-server}/bin/$exe" "$out/bin/$exe" \
> +        --set PYTHONPATH ${makePythonPath ([ etebase-server ])}
> +  done
> +''

This should be unnecessary when using `buildPythonApplication`
