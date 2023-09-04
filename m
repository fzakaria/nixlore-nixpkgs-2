From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-gamesdk: install header file
Date: Mon, 04 Sep 2023 02:11:21 +0000
Message-ID: <232962.rc1314379029@nixpkgs.nixlore.dev>
In-Reply-To: <232962.patch.a63ad8fca6d6@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev> <232962.patch.a63ad8fca6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962#discussion_r1314379029
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -14,6 +15,10 @@ stdenv.mkDerivation rec {
>      stripRoot = false;
>    };
>  
> +  outputs = [ "out" "dev" ];
> +
> +  buildInputs = [ gcc.cc.libgcc ];

```suggestion
  buildInputs = [ (stdenv.cc.cc.libgcc or null) ];
```

remember to remove the input

`buildInputs` should be below `nativeBuildInputs`
