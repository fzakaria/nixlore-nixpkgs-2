From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv-quality-menu
Date: Mon, 02 Jan 2023 18:33:36 +0000
Message-ID: <208659.c1369139513@nixpkgs.nixlore.dev>
In-Reply-To: <208659@nixpkgs.nixlore.dev>
References: <208659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208659#issuecomment-1369139513
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make a derivation, I should have something that look likes https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/video/mpv/scripts/youtube-quality.nix soon.
```nix
{ lib
, stdenvNoCC
, fetchFromGitHub
, oscSupport ? false
}:

stdenvNoCC.mkDerivation rec {
  pname = "mpv-quality-menu ";
  version = "v3.0.1";

  src = fetchFromGitHub {
    owner = "christoph-heinrich";
    repo = "mpv-quality-menu";
    rev = "${version}";
    sha256 = "1ds7sssi8gcm6bvya8wj6p8s05nbcwrrwizylgx64d8rxs5p3dp9";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    ls
    mkdir -p $out/share/mpv/scripts
    cp quality-menu.lua $out/share/mpv/scripts
  '' + lib.optionalString oscSupport ''
    cp quality-menu-osc.lua  $out/share/mpv/scripts
  '' + ''
    runHook postInstall
  '';

  passthru.scriptName = "quality-menu.lua";

  meta = with lib; {
    description = "A userscript for MPV that allows you to change youtube video quality (ytdl-format) on the fly";
    homepage = "https://github.com/jgreco/mpv-youtube-quality";
    license = licenses.gpl3Plus;
    platforms = platforms.all;
    maintainers = with maintainers; [ ];
  };
}%   
```
