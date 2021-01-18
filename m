From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang: fix cross compilation
Date: Mon, 18 Jan 2021 18:25:38 +0000
Message-ID: <100835.rc559738471@nixpkgs.nixlore.dev>
In-Reply-To: <100835.patch.8cbfee4c55a2@nixpkgs.nixlore.dev>
References: <100835@nixpkgs.nixlore.dev> <100835.patch.8cbfee4c55a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100835#discussion_r559738471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -43,16 +44,28 @@ let
>    inherit (stdenv.lib) optional optionals optionalAttrs optionalString;
>    wxPackages2 = if stdenv.isDarwin then [ wxmac ] else wxPackages;
>  
> +  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
> +  hipeSupport = (enableHipe && !isCross);

```suggestion
```
