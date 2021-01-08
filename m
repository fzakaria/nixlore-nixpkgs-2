From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gensio: 2.1.7 -> 2.2.1, ser2net: 4.2.1 -> 4.3.0
Date: Fri, 08 Jan 2021 21:40:04 +0000
Message-ID: <108808.rc554204599@nixpkgs.nixlore.dev>
In-Reply-To: <108808.patch.2faf844d8386@nixpkgs.nixlore.dev>
References: <108808@nixpkgs.nixlore.dev> <108808.patch.2faf844d8386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108808#discussion_r554204599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ser2net/default.nix b/pkgs/servers/ser2net/default.nix
> @@ -1,17 +1,31 @@
> [...]
> -  buildInputs = [ pkgconfig autoreconfHook gensio libyaml ];
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  buildInputs = [ pkg-config autoreconfHook gensio libyaml ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook  ];
  buildInputs = [ gensio libyaml ];
```
