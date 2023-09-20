From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Wed, 20 Sep 2023 10:15:48 +0000
Message-ID: <243137.rc1331402529@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271608336@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271608336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1331402529
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/feaser/openblt.git";
> +    rev = "openblt_v${version}";
> +    sparseCheckout = [ "Host/Source/" ];
> +    sha256 = "sha256-cWdc6Imd6IBqYQRNEafp3bDDQLgdpE90fxSkY+vzhAM=";
> +  };
> +
> +  preConfigure = "cd ./Host/Source/BootCommander/";

I tried over and over to get this thing to work and I can't. I need help @SuperSandro2000 @fgaz 
Since the CMakeList.txt file uses fixed paths for the executables ouptput dirs (https://github.com/feaser/openblt/blob/0e1104d711c3993cf83f47f7a6bef3485efeb3dc/Host/Source/LibOpenBLT/CMakeLists.txt#L71) I can't use `sourceRoot="source/Host/Source/BootCommander"` otherwise the linker fails with error. The reason is that the compilation works but the linker tries to output the file to the directory `../../../` that is out of scope in the nix sandbox build dir. The same values that control this behaviour (`PROJECT_OUTPUT_DIRECTORY,CMAKE_RUNTIME_OUTPUT_DIRECTORY`...) can't be overridden in `cmakeFlags` because they will not be read since cmake has precedence on the actual ones defined in the CMakeList.txt instead of the command line ones. So the last options are either to patch the cmake file or to just cd in to the folder and build from there. Otherwise I don't know how to build this program.
