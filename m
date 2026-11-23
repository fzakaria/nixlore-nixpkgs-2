From: "Nothing4You" <Nothing4You@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: Touch ID and Apple Watch unlock support on macOS doesn't work
Date: Mon, 23 Nov 2026 18:06:45 +0000
Message-ID: <241103.c7109669782@nixpkgs.nixlore.dev>
In-Reply-To: <241103@nixpkgs.nixlore.dev>
References: <241103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241103#issuecomment-7109669782
X-GitHub-Login: Nothing4You
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pulled some things I've found in other places together and put this in my nixpkgs overlay and it makes Touch ID unlock work:
```nix
keepassxc-bin = final.stdenv.mkDerivation rec {
  pname = "keepassxc-bin";
  version = "2.8.0";

  src = final.fetchurl {
    url = "https://github.com/keepassxreboot/keepassxc/releases/download/${version}/KeePassXC-${version}-1-arm64.dmg";
    sha256 = "hfDnXiWO9RPw/H9b9HDK0JQ7fX6BkbIXH5iYrTLmK5w=";
  };

  nativeBuildInputs = [final.undmg];

  sourceRoot = ".";

  installPhase = ''
    set -e
    runHook preInstall
    mkdir -p "$out/Applications"
    cp -r -- *.app "$out/Applications/"
    runHook postInstall
  '';

  # KeePassXC is notarized.
  dontFixup = true;
};
```
