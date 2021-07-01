From: "astatide" <astatide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Thu, 01 Jul 2021 06:54:58 +0000
Message-ID: <116393.c871976372@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#issuecomment-871976372
X-GitHub-Login: astatide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: fix is much easier than the following comment.  See the next comment below.

Looks like there's a bit of nasty business going on somewhere regarding the config.  I'm not an expert in cmake, but here's a grungy brute force "fix" added into the .nix file:

```
configurePhase = ''
    mkdir -p $out
    mkdir build
    cd build
    cmake -DCMAKE_INSTALL_PREFIX:PATH=$out -DCMAKE_BUILD_TYPE=Release ..

    # Not sure why the cmake paths aren't being set; there are, however, a few paths hard coded into files that need to be updated.
    sed -i "s|/lib|$out/lib|g" cmake_install.cmake
    sed -i "s|/etc|$out/etc|g" cmake_install.cmake
    sed -i "s|\''${CMAKE_INSTALL_PREFIX}|$out|g" cmake_install.cmake
    sed -i "s|/usr/share/|$out/share/|g" ../src/utils/paths.cpp
    sed -i "s|/usr/share/|$out/share/|g" ../src/utils/paths.h
    sed -i "s|/usr/share/|$out/share/|g" ../src/config/xml-config-loader.cpp
    sed -i "s|/usr/share/|$out/share/|g" ../src/config/xml-config-loader.h
  '';
```

This at least gets it to install, be found in the path, and look for the configuration file in the correct place (touchegg blows up if it can't find it whatever directory was in src/utils.paths.cpp).  It does not get the systemd file to work.  

Hopefully this gives some insight as to why touchegg isn't installing and that there's a more elegant solution for at least the cmake portion that doesn't involve sed.  I just did a quick and dirty mod because I missed gestures in X 

EDIT: found this [merged PR ](https://github.com/JoseExposito/touchegg/pull/467)you submitted to Touchegg; I haven't had the time to dig into the PR or this code properly, but it's curious that it's still not working.  Hmmm.
