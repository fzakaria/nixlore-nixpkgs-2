From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 14:06:32 +0000
Message-ID: <116747.rc596903952@nixpkgs.nixlore.dev>
In-Reply-To: <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r596903952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  goPackagePath = "golang.org/x/mobile";
> +  subPackages = [ "bind" "cmd/gobind" "cmd/gomobile" ];
> +  goDeps = ./deps.nix;
> +
> +  patches = [ ./resolve-nix-android-sdk.patch ];
> +
> +  buildInputs = [ makeWrapper ] ++ optional isDarwin xcodeWrapper;

```suggestion
  buildInputs = [ makeWrapper ] ++ optional stdenv.isDarwin xcodeWrapper;
```
