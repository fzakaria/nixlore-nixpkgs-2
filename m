From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:06:33 +0000
Message-ID: <202015.rc1032317256@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.2e7f0a84c020@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.2e7f0a84c020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032317256
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtserialport.nix b/pkgs/development/libraries/qt-6/modules/qtserialport.nix
> @@ -10,5 +10,5 @@ qtModule {
>    pname = "qtserialport";
>    qtInputs = [ qtbase ];
>    nativeBuildInputs = [ pkg-config ];
> -  propagatedBuildInputs = [ udev ];
> +  propagatedBuildInputs = lib.optionals (!stdenv.isDarwin) [ udev ];

```suggestion
  propagatedBuildInputs = lib.optionals (stdenv.isLinux) [ udev ];
```
