From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Fri, 29 Apr 2022 11:59:28 +0000
Message-ID: <170887.c1113228796@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1113228796
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yq is written as `buildPythonPackage` but in all-packages.nix, it is defined as `yq = python3.pkgs.toPythonApplication python3.pkgs.yq;`. I believe toPythonApplication should strip python from the propagated inputs: I dont want to develop with it, I want the application. Otherwise I would have selected the python module `yq`
