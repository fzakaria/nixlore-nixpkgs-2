From: "jellespijker" <jellespijker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Wed, 02 Nov 2022 18:37:29 +0000
Message-ID: <186570.c1301061628@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1301061628
X-GitHub-Login: jellespijker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova On of the Cura devs here and mostly responsible for implementing Conan as our dependency manager; Sorry, but not sorry ;-). No, in all fairness I hate to see all you package maintainers struggle with our new build setup. Not here to open up a discussion why we made the switch and if we can switch back, since the old method simply wasn't scale-able and maintainable for Ultimaker anymore. But I'm here to inquire about what issues you run into, and why you need such a "hacky" method.

I'm not familiar with NixOS, so I might miss some context about design philosophy and basic principle you guys/galls use over there.

Because we set our builds up in such away that we can build on 3 OSes, with 4 different compilers, either in a GitHub hosted runner or an a local system and it should all boil down to:

```
pip install conan
pip install sip
conan config install https://github.com/ultimaker/conan-config.git
conan profile new default --detect --force
conan remote remove cura
conan install cura/5.2.1@_/_ --build=missing --update -o cura:devtools=True -g VirtualPythonEnv -if cura_inst --json cura_inst/conan_install_info.json
conan install openssl/1.1.1l@_/_ --build=missing --update -o openssl:shared=True -g deploy
cp ./openssl/lib/*.so* ./cura_inst/bin/ || true
cp ./openssl/lib/*.dylib* ./cura_inst/bin/ || true
source venv/bin/activate
pyinstaller ./cura_inst/Ultimaker-Cura.spec
```

This should give you a standalone version of Cura 5.2.1 with all the Python modules, binaries and resources in the correct location: `./dist/Ultimaker-Cura/`
Where all the binaries are compiled on the current system for the current architecture and the default compiler.
> precompiled binaries are only hosted on the remote `cura` JFRog Artifactory, which require UltiMaker credentials. That is why you have to perform a `conan remote remove cura`. The `cura-ce` JFrog Artifactory hosts only the recipes and source files and exist to facilitate our community developers and other third parties (such as package maintainers). These recipes are used to download the sources and build the binaries according to the configuration and profiles installed with: `conan config install https://github.com/ultimaker/conan-config.git`. Since all of the binaries use the same conan profiles, architecture, compiler and os. We ensure compatibility.

As I said earlier I'm unfamiliar with you NixOS and how your packages are build and distributed. But I honestly don't know why you would want to patch the CMakeFiles? If I'm missing something here please me known.

I hope the steps described above will help you guys, see also our updated instructions on the Wiki:
- https://github.com/Ultimaker/Cura/wiki/Running-Cura-from-Source/
- https://github.com/Ultimaker/Cura/wiki/Build-With-GitHub-Actions

and you might get some inspiration from our workflow to create our own installer:
- https://github.com/Ultimaker/Cura/blob/main/.github/workflows/cura-installer.yml
