From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 12:22:57 +0000
Message-ID: <243459.rc1263673725@nixpkgs.nixlore.dev>
In-Reply-To: <243459.rc1263666444@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.rc1263666444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1263673725
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +    wheel
> +    websockets
> +  ] ++ uvicorn.optional-dependencies.standard;
> +
> +  preCheck = ''
> +    redis-server &
> +
> +    while ! redis-cli --scan ; do

@yu-re-ka built this section, but I think this just waits until the redis server is ready for connections.
