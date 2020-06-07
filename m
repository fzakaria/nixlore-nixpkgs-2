From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geant4: init at 10.6.2
Date: Sun, 07 Jun 2020 08:01:42 +0000
Message-ID: <89688.rc436336932@nixpkgs.nixlore.dev>
In-Reply-To: <89688.patch.6fa6decdedfd@nixpkgs.nixlore.dev>
References: <89688@nixpkgs.nixlore.dev> <89688.patch.6fa6decdedfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89688#discussion_r436336932
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -44,6 +53,16 @@ stdenv.mkDerivation rec {
>      sha256 = "0vznm3pjlbihjy1wsxc4gj229k0dzc283wvil2xghyl08vwdpnpc";
>    };
>  
> +  boost_python_lib = "python${builtins.replaceStrings ["."] [""] python3.pythonVersion}";

This might be a widely known thing.  But it's the first time I've encountered these particular "make boost work with python" incantations.  Can you add a comment explaining?  Or is this just something that everyone who needs to know already knows / explained elsewhere?

Specifically, I'm curious because this is different from the previous version in the g4py/default.nix file:

```
  postPatch = ''
    cd environments/g4py
  '';

  preConfigure = ''
    # Fix for boost 1.67+
    substituteInPlace CMakeLists.txt \
    --replace "find_package(Boost)" "find_package(Boost 1.40 REQUIRED COMPONENTS python${builtins.replaceStrings ["."] [""] python.pythonVersion})"
    for f in `find . -name CMakeLists.txt`; do
      substituteInPlace "$f" \
        --replace "boost_python" "\''${Boost_LIBRARIES}"
    done
  '';
```
