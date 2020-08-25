From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Tue, 25 Aug 2020 20:51:30 +0000
Message-ID: <95925.rc476729459@nixpkgs.nixlore.dev>
In-Reply-To: <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r476729459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdragon/default.nix b/pkgs/applications/misc/xdragon/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk3 ];
> +
> +  installFlags = [ "PREFIX=${placeholder "out"}/bin" ];
> +  postInstall = ''
> +    mv $out/bin/dragon $out/bin/xdragon
> +  '';

if the intended behavior is for it to be named dragon, we should keep it as dragon. and maybe just add a link to it:
```
  ln -s $out/bin/dragon $out/bin/xdragon
```

if this was done to avoid the scenario of conflicts with the existing `dragon` package, then we use `lib.lowPrio` in `all-packages.nix` to make the existing dragon prefered
