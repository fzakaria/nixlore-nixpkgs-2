From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 16 May 2023 08:17:59 +0000
Message-ID: <231989.c1549211865@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1549211865
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsagbuya a few hints which might be helpful:

  * On issues of how to build and test stuff, I've found [this manual](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) very helpful. To quickly build while testing, it is usually easiest to run `nix-build <YOUR_NIXPKGS_DIR_PATH> -A <PACKAGE_NAME>`
  * it took me quite a while to figure out how to make the python packages actually find the binary ones. In normal executables Nix patches the `rpath` to make them load libraries from the store. The `ctypes` load libraries from default paths instead. It seems to be a common practice to patch the python files to replace the filenames of the `.so` libs to their full path in store. In the most cases in `nixpkgs`, this is done when applying a `.patch` file, which is preprocessed to contain the pathes in place of `@some_lib@` placeholders. You can find many examples in `nixpkgs`, just grep for the word `patches` in `python-modules`. It can be easier though to just find and replace the paths if it is all you have to patch, unless the `nixpkgs` people object to this pattern. I have done this in some other (internal) package by adding this to `buildPythonPackage`:
```
postFixup = ''
        substituteInPlace $out/${python.sitePackages}/andor_emccd/*.py \
          --replace "\"/usr/local/etc/andor\"" "\"${andor-sdk}/etc/andor\"" \
          --replace "\"libandor.so\"" "\"${andor-sdk}/lib/libandor.so\""
      '';
```
where `substituteInPlace` is a function described in the manual, `python` which I take `site-packages` from has to be added to file's arguments, and `andor-sdk` here is the input you want to link to (in your case the linux-gpib).
Hope this saves you a bit of grey hair ;)
