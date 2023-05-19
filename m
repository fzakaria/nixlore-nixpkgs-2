From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Fri, 19 May 2023 00:30:59 +0000
Message-ID: <216466.rc1198417705@nixpkgs.nixlore.dev>
In-Reply-To: <216466.patch.137b97e2f619@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev> <216466.patch.137b97e2f619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#discussion_r1198417705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -15,7 +15,14 @@ buildGoModule rec {
>  
>    modRoot = "./src/cmd/linuxkit";
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [ Virtualization ];
> +  patches = [ ./darwin-os-version.patch ./support-apple-11-sdk.patch ];

```suggestion
  patches = [
    ./darwin-os-version.patch
    ./support-apple-11-sdk.patch
  ];
```
