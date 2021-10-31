From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sun, 31 Oct 2021 09:31:28 +0000
Message-ID: <141883.rc739783315@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc731594435@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc731594435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r739783315
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -181,6 +181,10 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> +  preBuild = ''
> +    echo 'note: the build is silent. please wait'

edit: no, `ninja -d explain` is too verbose

`ninja -d explain` could be another "reasonable default" for ninja

this makes ninja explain the "why?" of its actions
for example
```
ninja -d explain install
ninja explain: output build.ninja older than most recent input CMakeFiles/3.21.2/CMakeCCompiler.cmake (1635672439927832152 vs 1635672447966884550)
[0/1] Re-running CMake...
```
