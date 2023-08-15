From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Tue, 15 Aug 2023 18:19:14 +0000
Message-ID: <249159.c1679387539@nixpkgs.nixlore.dev>
In-Reply-To: <249159@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#issuecomment-1679387539
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, please don't duplicate code. Add a derivation argument:

```nix
...
, libqt5pas
, yandex-ffmpeg-codecs
, edition ? "stable"
}:

let
  version = {
    corporate = "23.5.1.804-1";
    beta = "23.7.1.1148-1";
    stable = "23.7.1.1215-1";
  }.${edition};

  sha256 = {
    stable = "sha256-AKqdwrCs9qLyy23Yqh0eN8tgxpw6S4V5plCT7vE2gic=";
    beta = "sha256-SJbuT2MnsXcqOSk4xCUokseDotjbWgAnvwnfNPF9zi4=";
    corporate = "sha256-43K8dA+TjQsvXvA2m51O5bhVPATOmSg1/GzY633npls=";
  }.${edition};

in stdenv.mkDerivation {
  pname = if edition == "stable" then "yandex-browser" else "yandex-browser-${edition}";
  inherit version;

  src = fetchurl {
    url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/yandex-browser-${edition}/yandex-browser-${edition}_${version}_amd64.deb";
    inherit sha256;
  };

  ...

  installPhase = ''
    substituteInPlace $out/share/applications/yandex-browser.desktop --replace /usr/ $out/
    ln -sf ${yandex-ffmpeg-codecs}/lib/libffmpeg.so $out/opt/yandex/browser/libffmpeg.so
    ln -sf $out/opt/yandex/browser/yandex-browser $out/bin/yandex-browser
    ln -sf $out/opt/yandex/browser/yandex-browser $out/bin/yandex-browser-${edition}
  '';
};
```

```nix
{
  yandex-browser-beta = yandex-browser.override { edition = "beta"; };
  yandex-browser-corporate = yandex-browser.override { edition = "corporate"; };
}
```
