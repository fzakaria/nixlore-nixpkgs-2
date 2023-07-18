From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some files of selenium python module are not packaged
Date: Tue, 18 Jul 2023 19:32:14 +0000
Message-ID: <230232.c1640886377@nixpkgs.nixlore.dev>
In-Reply-To: <230232@nixpkgs.nixlore.dev>
References: <230232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230232#issuecomment-1640886377
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the hack I used to get it working
```nix
with import <nixpkgs> {};

let
  webdriver_prefs_json = fetchurl {
    url = "https://raw.githubusercontent.com/SeleniumHQ/selenium/trunk/third_party/js/selenium/webdriver.json";
    sha256 = "sha256-lGrdKYpeI0bj1T0cvorXwz5JlBMFEfbYt5JovlC3o0w=";
  };

  myPython = python3.override {
    packageOverrides = self: super: {
      selenium = super.selenium.overrideAttrs (oldAttrs: rec {
        postInstall = ''
          cp ${webdriver_prefs_json} $out/lib/python3.10/site-packages/selenium/webdriver/firefox/webdriver_prefs.json
        '';
      });
    };
  };
in
pkgs.mkShell {
  buildInputs = [
    myPython.pkgs.pythonPackages.selenium
  ];
}
```
