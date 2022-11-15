From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Tue, 15 Nov 2022 18:30:51 +0000
Message-ID: <197501.c1315710402@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1315710402
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fiddled a bit with the package definition.
I fulfilled all pkg-config complaints of missing packages but the app still crashes (maybe it receives malformed json from the api).
Here is what I used:
```
{ lib
, stdenv
, cmake
, pkg-config
, libmicrohttpd
, curl
, openssl
, jsoncpp
, libxml2
, ffmpeg
, gst_all_1
, youtube-dl
, boost
, websocketpp
, libadwaita
, gtkmm4
, libsecret
, fetchFromGitLab
, makeWrapper
, xdg-utils
, pcre
, pcre2
, util-linux
, libselinux
, libsepol
, fribidi
, libgcrypt
, libthai
, libgpg-error
, libdatrie
, gnutls
, xorg
, libtasn1
, p11-kit
}:

stdenv.mkDerivation rec {
  pname = "headlines";
  version = "0.7.2";

  src = fetchFromGitLab {
    owner = "caveman250";
    repo = "Headlines";
    rev = version;
    sha256 = "sha256-wamow0UozX5ecKbXWOgsWCerInL4J0gK0+Muf+eoO9k=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    makeWrapper
  ];

  buildInputs = [
    pcre
    pcre2
    p11-kit
    libtasn1
    gnutls
    xorg.libXdmcp
    fribidi
    util-linux
    libselinux
    libsepol
    libgcrypt
    libthai
    libgpg-error
    libdatrie
    libmicrohttpd
    curl
    openssl
    jsoncpp
    libxml2
    ffmpeg
    youtube-dl
    boost
    websocketpp
    libadwaita
    gtkmm4
    libsecret
    gst_all_1.gstreamer 
  ] ++ (with gst_all_1; [
    gstreamer
    gst-libav
    gst-plugins-base
    (gst-plugins-good.override { gtkSupport = true; })
    gst-plugins-bad
  ]);

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
    "-DDIST_BUILD=ON"
  ];

  postFixup = ''
    wrapProgram "$out/bin/headlines" \
      --prefix PATH : "${lib.makeBinPath [ xdg-utils youtube-dl ffmpeg ]}" \
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
  '';

  meta = with lib; {
    description = "GTK4 / Libadwaita Reddit client written in C++";
    homepage = "https://gitlab.com/caveman250/Headlines";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ chuangzhu ];
  };
}
```
A lot of dependencies, maybe should be reported upstream and ask for a dependency cleanup..
