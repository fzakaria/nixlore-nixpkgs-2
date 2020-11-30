From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archi: init at 4.7.1
Date: Mon, 30 Nov 2020 23:42:33 +0000
Message-ID: <103355.rc532976139@nixpkgs.nixlore.dev>
In-Reply-To: <103355.patch.e50353238c46@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev> <103355.patch.e50353238c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355#discussion_r532976139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      ''
> +        for i in configuration features p2 plugins Archi.ini Archi
> +        do

```suggestion
        for f in configuration features p2 plugins Archi.ini Archi; do
```
