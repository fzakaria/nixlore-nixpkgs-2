From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 16:09:51 +0000
Message-ID: <186599.c1214407726@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214407726
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, stdenv
, fetchFromGitHub
, qtbase
, wrapQtAppsHook
}:

stdenv.mkDerivation {
  pname = "qarma";
  version = "unstable-2022-01-06";

  src = fetchFromGitHub {
    owner = "luebking";
    repo = "qarma";
    rev = "6ee1a72635d0f7974a4e38c348a511f12b593043";
    hash = "sha256-P4Hc2Q3id2M9XGexic4hoPTngdV/hYcaizUuc06LuHU=";
  };

  nativeBuildInputs = [ qtbase wrapQtAppsHook ];

  buildPhase = ''
    export QMAKEPATH=${qtbase.dev}
    qmake
  '';
}
```
This complains about `Project ERROR: Could not find feature thread.` instead of `linux-g++`, definitely some progress.
