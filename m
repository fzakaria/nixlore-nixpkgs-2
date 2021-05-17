From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 17 May 2021 00:39:48 +0000
Message-ID: <121555.rc633163981@nixpkgs.nixlore.dev>
In-Reply-To: <121555.patch.9854504df891@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev> <121555.patch.9854504df891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#discussion_r633163981
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mix2nix/default.nix b/pkgs/development/tools/mix2nix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "mix2nix";
> +    rev = "b153a252f0689d3f6919e16c2df2fb3b6bcc9d2a";
> +    sha256 = "15wyz7gdjywsqvsf1ad9gklvqsqi7lwgmyks3bjlc2sk6kpdxdmi";
> +  };
> +
> +  buildInputs = [ elixir erlang ];
> +
> +  buildPhase = "mix escript.build";

elixir should just be needed for the build, but not runtime. Also will likely be more friendly to cross compilation situations.
```suggestion
  nativeBuildInputs = [ elixir ];
  buildInputs = [ erlang ];

  buildPhase = "mix escript.build";
```
