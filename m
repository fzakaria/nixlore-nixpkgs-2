From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Tue, 11 Oct 2022 22:19:07 +0000
Message-ID: <195556.c1275340950@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1275340950
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tinkered with this abit, here's what I have right now:

  default.nix
```nix
{ stdenv
, lib
, fetchFromGitHub
, makeDesktopItem
, copyDesktopItems
, cmake
, ninja
, openssl
, pkg-config
, boost
, python3
, SDL2
, dbus
, zlib
}:

stdenv.mkDerivation rec {
  pname = "vita3k";
  version = "unstable-2022-10-09";

  src = fetchFromGitHub {
    owner = "Vita3K";
    repo = "Vita3K";
    rev = "45bdd66556b6c6c49411c58c0aeb8f12973cf40c";
    fetchSubmodules = true;
    sha256 = "sha256-edrLeJkacKFMV4f2ytJlHp68FlygDWgxoZ7xJliqS6g=";
  };

  postPatch = ''
    # Don't force the need for a static boost
    substituteInPlace CMakeLists.txt \
      --replace 'set(Boost_USE_STATIC_LIBS ON)' '# set(Boost_USE_STATIC_LIBS ON)'

    # Disable checks for .git directories
    substituteInPlace external/CMakeLists.txt \
      --replace 'check_submodules_present()' '# check_submodules_present()'
  '';

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    copyDesktopItems
  ];

  buildInputs = [
    openssl
    boost
    python3
    SDL2
    dbus
    zlib
  ];

  # This thrashes ir/opt/* source code paths in external/dynarmic/src/dynarmic/CMakeLists.txt
  dontFixCmake = true;

  cmakeFlags = [
    "-DUSE_VITA3K_UPDATE=OFF"
    "-DUSE_DISCORD_RICH_PRESENCE=OFF" # tries to download something at configure time
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib}
    cp -r bin $out/lib/${pname}
    ln -s $out/{lib/${pname},bin}/Vita3K
    install -Dm644 ../data/image/icon.png $out/share/icons/hicolor/128x128/apps/${pname}.png

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = pname;
      desktopName = "Vita3K";
      exec = "Vita3K";
      icon = pname;
    })
  ];

  meta = with lib; {
    description = "Experimental PlayStation Vita emulator";
    homepage = "https://vita3k.org/";
    license = licenses.gpl2Only;
    maintainers = with maintainers; [ annaaurora ];
  };
}

```
  all-packages.nix
Regular `clangStdenv` caused a crash inside Clang while compiling spdlog, picking a newer LLVM version fixes that.
```nix
vita3k = callPackage ../applications/emulators/vita3k {
  stdenv = llvmPackages_14.stdenv;
};
```
The install output isn't perfect (we certainly don't need `lib/vita3k/update-vita3k.sh`) and I haven't checked if `python3` belongs into `nativeBuildInputs` or `buildInputs` but with this it builds & installs now. The one problem I haven't solved yet is that it tries to write new files and directories in the same directory the binary is in, which won't work:
<https://github.com/Vita3K/Vita3K/blob/b6e0a0e274dad06575261c634b4c4ab3dae26faf/vita3k/util/src/util.cpp#L82>
```console
File log initialization failed: Failed opening file /nix/store/m2r2cz46yjb5h0g684i9j7djzapvb6cf-vita3k-unstable-2022-10-09/lib/vita3k/vita3k.log for writing: Read-only file system
```
(haven't checked where this one happens but you should be able to reproduce & debug this on your end)
```console
terminate called after throwing an instance of 'boost::filesystem::filesystem_error'
  what():  boost::filesystem::create_directory: Permission denied: "/dev/shm/vita3k/data/config"
fish: Job 1, './vita3k/Vita3K' terminated by signal SIGABRT (Abbruch)
```
If I copy the directory out of the store and make everything in it writable, the GUI launches though.
![Bildschirmfoto von 2022-10-12 00-05-26](https://user-images.githubusercontent.com/23431373/195207160-a8955654-ad16-41ad-91da-331e2ac03aa4.png)

I don't own a PS Vita to dump any firmware or games from so that's as far as I can test.
