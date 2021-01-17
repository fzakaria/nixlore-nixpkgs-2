From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Sun, 17 Jan 2021 09:51:46 +0000
Message-ID: <104003.rc559121415@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.d458869fc1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r559121415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sqlparse
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin" "$out/lib"
> +    cp -r "." "$out/lib/${pname}"
> +    ln -s "$out/lib/${pname}/manage.py" "$out/bin/${pname}"
> +    wrapProgram "$out/bin/${pname}" --prefix PYTHONPATH : "$PYTHONPATH"

I would prefer if you wouldn't use pname here. It makes this part a bit more complex than it needs to be.
