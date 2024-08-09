From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Fri, 09 Aug 2024 22:00:46 +0000
Message-ID: <257156.c2278807153@nixpkgs.nixlore.dev>
In-Reply-To: <257156@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#issuecomment-2278807153
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@quag @wegank I have been able to use the code below. Compared to this PR, I haved:
* updated to 0.16
* update `src` (not on GitHub anymore)
* adjusted the font search path in order to incorporate both your suggestions (see [docs](https://git.hq.sig7.se/zutty.git/blob/HEAD:/doc/USAGE.org#l587)). This feels like a sane approach here.

I was able to run this with `zutty -font Hack` (using NerdFonts).

@quag Do you want to maybe update your PR accordingly (i.e. update title + include my changes)?

```nix
{
  lib,
  stdenv,
  fetchgit,
  pkg-config,
  freetype,
  wafHook,
  python3,
  libXmu,
  glew-egl,
  ucs-fonts,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "zutty";
  version = "0.16";

  src = fetchgit {
    url = "https://git.hq.sig7.se/zutty.git";
    rev = "33dcbd24ae9ab4f8005ce7ba9fad9821091bb8bc"; # 20240607
    hash = "sha256-c1SGN1yhL+gSzLYdMOfxUpVhoMXi0P6gbhBwRkeeuoQ=";
  };

  postPatch = let
    fontpaths = [
      "/run/current-system/sw/share/X11/fonts" # available if fonts.fontDir.enable = true
      "${ucs-fonts}/share/fonts"
    ];
  in ''
    substituteInPlace src/options.h \
      --replace-fail /usr/share/fonts ${builtins.concatStringsSep ":" fontpaths}
  '';

  nativeBuildInputs = [
    pkg-config
    wafHook
    python3
  ];

  buildInputs = [
    freetype
    libXmu
    glew-egl
  ];

  meta = {
    homepage = "https://tomscii.sig7.se/zutty/";
    description = "X terminal emulator rendering through OpenGL ES Compute Shaders";
    license = lib.licenses.gpl3Plus;
    maintainers = [lib.maintainers.quag];
    platforms = lib.platforms.linux;
  };
})

```
