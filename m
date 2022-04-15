From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.20.5 -> 1.20.6
Date: Fri, 15 Apr 2022 16:47:23 +0000
Message-ID: <168740.rc851372503@nixpkgs.nixlore.dev>
In-Reply-To: <168740.patch.6db79fb69897@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev> <168740.patch.6db79fb69897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740#discussion_r851372503
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -17,23 +17,24 @@
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildAndTestSubdir = "cli";
>  
>    buildInputs = lib.optionals stdenv.isDarwin
> -    [ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ];
> +    [ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ]
> +  ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ lld ];

Nice, thanks


What about something like

```
buildInputs = lib.optionals stdenv.isDarwin
    ([ libiconv libobjc Security CoreServices Metal Foundation QuartzCore ]
  ++ lib.optionals stdenv.isAarch64 [ lld ]);
```
