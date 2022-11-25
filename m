From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:06:48 +0000
Message-ID: <202015.rc1032317437@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.65a2669c011e@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.65a2669c011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032317437
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtspeech.nix b/pkgs/development/libraries/qt-6/modules/qtspeech.nix
> @@ -1,15 +1,19 @@
> [...]
>  }:
>  
>  qtModule {
>    pname = "qtspeech";
>    qtInputs = [ qtbase qtmultimedia ];
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ flite alsa-lib speechd ];
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [ flite alsa-lib speechd ];

```suggestion
  buildInputs = lib.optionals (stdenv.isLinux) [ flite alsa-lib speechd ];
```
