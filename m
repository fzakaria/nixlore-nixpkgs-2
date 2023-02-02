From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv 4.7.0 in nixpkgs master has link errors
Date: Thu, 02 Feb 2023 08:48:13 +0000
Message-ID: <214124.c1413352647@nixpkgs.nixlore.dev>
In-Reply-To: <214124@nixpkgs.nixlore.dev>
References: <214124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214124#issuecomment-1413352647
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave: Could you try building your flake with nixpkgs from the staging branch ? There are some changes that I've made to this package which are not yet merged into master https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/opencv/4.x.nix, maybe it'll help.
Also, I'm not very knowledgeable how c++ linking/compiling works, but from the look of this error messages it seems that dependencies of opencv - such as openmp, gstreamer, opencl, etc are missing from the environment. What if you add them explicitly, probably through opencv4.buildInputs ?
P. S. Maintainers listed for this package seems to be not active anymore (they've never responded me from the last october till today)
