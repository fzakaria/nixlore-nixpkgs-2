From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.openssl_3_0 fails to build
Date: Fri, 09 Sep 2022 20:06:40 +0000
Message-ID: <160756.c1242411468@nixpkgs.nixlore.dev>
In-Reply-To: <160756@nixpkgs.nixlore.dev>
References: <160756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160756#issuecomment-1242411468
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My notes:

From IRC:
> heat:  you're linking against a static crtbegin. that is not correct (in this case, you seem to be making a shared lib or a pie executable)
> dalias: for some reason you're linking the wrong crt startfiles
> heat: I would take a look at i.e alpine's PKGBUILD and see what they're doing, and compare that with nix

https://askubuntu.com/questions/530617/how-to-make-a-static-binary-of-coreutils

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/default.nix#L115
