From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k4dirstat: init at 3.2.1
Date: Wed, 24 Jun 2020 11:12:20 +0000
Message-ID: <91345.r436543416@nixpkgs.nixlore.dev>
In-Reply-To: <91345@nixpkgs.nixlore.dev>
References: <91345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91345#pullrequestreview-436543416
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some spacing + meta stuff seems odd, heres a suggestion:
```nix
{ stdenv
, mkDerivation
, fetchFromGitHub
, extra-cmake-modules
, kdoctools
, kiconthemes
, kio
, kjobwidgets
, kxmlgui
}:

mkDerivation rec {
  pname = "k4dirstat";
  version = "3.2.1";

  src = fetchFromGitHub {
    owner = "jeromerobert";
    repo = pname;
    rev = version;
    sha256 = "15xjb80jq6vhzvzx4l341f40d8a23w1334qh6cczqm9adfnzycp7";
  };

  nativeBuildInputs = [ extra-cmake-modules kdoctools kxmlgui ];
  buildInputs = [ kiconthemes kio kjobwidgets ];

  meta = with stdenv.lib; {
    homepage = "https://github.com/jeromerobert/k4dirstat";
    description = "A small utility program that sums up disk usage for directory trees";
    license = licenses.gpl2;
    maintainers = [ maintainers.raboof ];
    platforms = platforms.linux;
  };
}
```
