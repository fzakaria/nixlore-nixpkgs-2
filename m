From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Tue, 25 Jul 2023 08:32:58 +0000
Message-ID: <244647.rc1273191999@nixpkgs.nixlore.dev>
In-Reply-To: <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1273191999
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, lib
> +, libadwaita
> +, python3Packages
> +, python3
> +, wrapGAppsHook4
> +}:
> +let
> +  latinmodern-math = fetchzip {

This font already exist in nixpkgs:

```
$ nix-build -A lmmath && find ./result/share/fonts -type f
/nix/store/72hngp1bqdl5d0m1zp81ynxwlzkdn31c-lmmath-1.959
./result/share/fonts/opentype/latinmodern-math.otf
```

I suggest to use that instead of adding code here to fetch it again.
