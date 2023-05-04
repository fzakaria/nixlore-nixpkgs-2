From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Thu, 04 May 2023 02:30:08 +0000
Message-ID: <229551.c1533995804@nixpkgs.nixlore.dev>
In-Reply-To: <229551@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#issuecomment-1533995804
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have redone the package using `stdenv.mkDerivation` and `fetchYarnDeps`.  I could not figure out how, or if it's even possible to make `quasar` run `electron-builder` offline, so we run `quasar build --mode electron --skip-pkg` and then copy `node_modules` into the output directory, instead of getting an `.asar` archive.
