From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: fix build
Date: Sat, 29 Apr 2023 13:34:07 +0000
Message-ID: <228905.rc1181079484@nixpkgs.nixlore.dev>
In-Reply-To: <228905.patch.f7a917cbc5b4@nixpkgs.nixlore.dev>
References: <228905@nixpkgs.nixlore.dev> <228905.patch.f7a917cbc5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228905#discussion_r1181079484
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32203,7 +32203,11 @@ with pkgs;
>  
>    moonlight-embedded = callPackage ../applications/misc/moonlight-embedded { };
>  
> -  moonlight-qt = libsForQt5.callPackage ../applications/misc/moonlight-qt { };
> +  moonlight-qt = libsForQt5.callPackage ../applications/misc/moonlight-qt {
> +    SDL2 = SDL2.override {

```suggestion
    SDL2 = buildPackages.SDL2.override {
```

Just making the override cross-friendly.
