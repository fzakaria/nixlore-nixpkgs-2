From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Thu, 03 Sep 2020 05:04:45 +0000
Message-ID: <96985.r481494586@nixpkgs.nixlore.dev>
In-Reply-To: <96985@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#pullrequestreview-481494586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`wrapQtAppsHook` exists to do this for us. If you change the deriver from `stdenv.mkDerivation` to `mkDerivation` it will add the hook automatically. Also note, while those seem to be named exactly the same, `mkDerivation` will come from the `qt5` attribute set because of the callPackage function (that I believe) this package should be using. You should also condition it's adding on `optionals enableQt`.
