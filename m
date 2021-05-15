From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sat, 15 May 2021 12:56:08 +0000
Message-ID: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the last available version as the project has been archived, also fix the build.

Previous failure:

https://hydra.nixos.org/build/142008015/nixlog/2
```
[...]
FAILED: Libraries/plist/CMakeFiles/plist.dir/Sources/Format/Encoding.cpp.o 
/nix/store/zzvq5qwlm2xikawfqxb0q8gl2bw391a9-gcc-wrapper-10.2.0/bin/g++ -Dplist_EXPORTS -I/nix/store/pj89fimswl2c12dazdfy8cyka7037s6r-libxml2-2.9.10-dev/include/libxml2 -I../Libraries/plist/Headers -I../Libraries/plist/PrivateHeaders -I../Libraries/libutil/Headers -I../Libraries/ext/Headers -std=c++11 -fno-rtti -fno-exceptions -O3 -DNDEBUG -fPIC -Wall -Werror -Wno-multichar -Wno-sign-compare -fdiagnostics-color -MD -MT Libraries/plist/CMakeFiles/plist.dir/Sources/Format/Encoding.cpp.o -MF Libraries/plist/CMakeFiles/plist.dir/Sources/Format/Encoding.cpp.o.d -o Libraries/plist/CMakeFiles/plist.dir/Sources/Format/Encoding.cpp.o -c ../Libraries/plist/Sources/Format/Encoding.cpp
../Libraries/plist/Sources/Format/Encoding.cpp: In static member function 'static std::vector<unsigned char> plist::Format::Encodings::BOM(plist::Format::Encoding)':
../Libraries/plist/Sources/Format/Encoding.cpp:75:5: error: 'abort' was not declared in this scope
   75 |     abort();
      |     ^~~~~
../Libraries/plist/Sources/Format/Encoding.cpp: In function 'Endian EncodingEndian(plist::Format::Encoding)':
../Libraries/plist/Sources/Format/Encoding.cpp:105:5: error: 'abort' was not declared in this scope
  105 |     abort();
      |     ^~~~~
[...]
```
###### Motivation for this change

ZHF: #122042

@jonringer (ping meant for @NixOS/nixos-release-managers)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- xcbuild
- xcbuild6Hook
- xcbuildHook
- xcodebuild6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123106
base-commit: 65dbed73949e4c0207e75dcc7271b29f9e457670
