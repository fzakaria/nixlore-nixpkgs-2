From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Wed, 30 Aug 2023 13:31:51 +0000
Message-ID: <249654.c1699183963@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1699183963
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a working build with the latest commit, but can't test on an Nvidia card. It's working for me on an AMD card using all the various switches and recording types. Wayland is working with monitor capture, sound with Pipewire/virtual sinks, etc.. The only downside I can see is since wrapProgram is used, the instructions on the site for saving/stopping replay mode don't work since the program is called '.gpu-screen-recorder' when wrapped, so you have to kill '.gpu-screen-recorder'.

I'm also a new contributor to NixOS, so if there are any tips to make this package better, please let me know.

``` nix
{ stdenv
, lib
, fetchgit
, makeWrapper
, pkg-config
, cudatoolkit
, glew
, libX11
, libXcomposite
, glfw
, libpulseaudio
, ffmpeg
, wayland
, libdrm
, libva
, libcap
, libglvnd
, libXrandr
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "gpu-screen-recorder";
  version = "3.0.0";

  src = fetchgit {
    url = "https://repo.dec05eba.com/gpu-screen-recorder";
    rev = "d6cf3b73549f48bb1a640e6359fc45ee776b7188";
    hash = "sha256-5aUmuf2p7lL28OiLkhT+UX0w+K3Vsf/2uPxydj33+5E=";
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    glew
    libX11
    libXcomposite
    glfw
    libpulseaudio
    ffmpeg
    wayland
    libdrm
    libcap
    libva
    libglvnd
    libXrandr
  ];

  buildPhase = ''
    ./build.sh
  '';

  installPhase = ''
    install -Dt $out/bin gpu-screen-recorder
    install -Dt $out/bin gsr-kms-server
    wrapProgram $out/bin/gpu-screen-recorder --prefix LD_LIBRARY_PATH : ${libglvnd}/lib --prefix PATH : $out/bin
  '';

  meta = with lib; {
    description = "A screen recorder that has minimal impact on system performance by recording a window using the GPU only";
    homepage = "https://git.dec05eba.com/gpu-screen-recorder/about/";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ babbaj keenanweaver ];
    platforms = [ "x86_64-linux" ];
  };
})

```
