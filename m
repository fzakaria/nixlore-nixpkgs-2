From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curseofwar,curseofwar-sdl: 1.2.0 -> 1.3.0
Date: Thu, 30 Jul 2020 04:38:35 +0000
Message-ID: <93405.rc462729855@nixpkgs.nixlore.dev>
In-Reply-To: <93405.patch.5d85ffea0903@nixpkgs.nixlore.dev>
References: <93405@nixpkgs.nixlore.dev> <93405.patch.5d85ffea0903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93405#discussion_r462729855
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/curseofwar/default.nix b/pkgs/games/curseofwar/default.nix
> @@ -1,28 +1,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "a-nikolaev";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1bj3lv5vrnwzzkgj31pyf1lzkz10qphvzlfz7a3j4plqkczjq92y";
> +    sha256 = "1wd71wdnj9izg5d95m81yx3684g4zdi7fsy0j5wwnbd9j34ilz1i";
>    };

This could fix the macOS build: https://github.com/a-nikolaev/curseofwar/blob/3386ae847e5d674fa79136c567f27eef962e0b9b/Makefile#L2

```
  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
  ];
```
