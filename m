From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geant4: init at 10.6.2
Date: Sun, 07 Jun 2020 15:08:58 +0000
Message-ID: <89688.rc436372928@nixpkgs.nixlore.dev>
In-Reply-To: <89688.rc436336932@nixpkgs.nixlore.dev>
References: <89688@nixpkgs.nixlore.dev> <89688.rc436336932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89688#discussion_r436372928
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -44,6 +53,16 @@ stdenv.mkDerivation rec {
>      sha256 = "0vznm3pjlbihjy1wsxc4gj229k0dzc283wvil2xghyl08vwdpnpc";
>    };
>  
> +  boost_python_lib = "python${builtins.replaceStrings ["."] [""] python3.pythonVersion}";

Yes, this is a known breaking change in boost. With respect to upstream this is https://bugzilla-geant4.kek.jp/show_bug.cgi?id=2059
