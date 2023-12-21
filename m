From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listen1: init at 2.31.0
Date: Thu, 21 Dec 2023 23:40:19 +0000
Message-ID: <259496.rc1434593192@nixpkgs.nixlore.dev>
In-Reply-To: <259496@nixpkgs.nixlore.dev>
References: <259496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259496#discussion_r1434593192
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/listen1/default.nix b/pkgs/applications/audio/listen1/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit name src;
> +
> +  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
> +    ++ [ pkgs.libsecret ];

Or just?

```suggestion
  extraPkgs = pkgs: [ pkgs.libsecret ];
```
