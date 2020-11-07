From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Package,Module}: set trimpath in GOFLAGS
Date: Sat, 07 Nov 2020 06:38:14 +0000
Message-ID: <102986.rc519134231@nixpkgs.nixlore.dev>
In-Reply-To: <102986.patch.09677f114a4a@nixpkgs.nixlore.dev>
References: <102986@nixpkgs.nixlore.dev> <102986.patch.09677f114a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102986#discussion_r519134231
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -121,12 +117,12 @@ let
> [...]
> -    nativeBuildInputs = [ removeReferencesTo go ] ++ nativeBuildInputs;
> +    nativeBuildInputs = [ go ] ++ nativeBuildInputs;
>  
>      inherit (go) GOOS GOARCH;
>  
>      GO111MODULE = "on";
> -    GOFLAGS = "-mod=vendor";
> +    GOFLAGS = [ "-mod=vendor" ] ++ lib.optional (!allowGoReference) [ "-trimpath" ];

this should be `optionals` since the second argument is a list.
```suggestion
    GOFLAGS = [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
```

I usually avoid using `optional` because is counterintuitive and often misused https://github.com/NixOS/nixpkgs/pull/60123 https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
