From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Fri, 15 Dec 2023 09:27:07 +0000
Message-ID: <256170.c1857552781@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#issuecomment-1857552781
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oliverpauffley sorry for not following up here, I completely missed the notification!

Last time I tried using `buildNpmPackage` with tarball downloaded from npm together with `dontNpmBuild = true` I couldn't really make that work too.

Normally you'd use `buildNpmPackage`/`buildYarnPackage` with actual source code of the package, but of course a lot of real world JS packages are currently not practical or possible to build with Nix (without substantially patching the packages themselves), whether it's due to Nix tooling for JS ecosystem lacking (the biggest problem for me personally being no support for lockfiles of popular package managers other than npm and yarn), or the packages themselves relying on non Nix friendly things as part of their build process, or both.

Downloading the built tarball from npm and treating it as source code with no build process is a good workaround, and I feel like I had seen `buildNpmPackage` used like that somewhere (which is probably why I also tried that), but now that I think about it, it is a bit of an overkill, and raw `mkDerivation` should be more than enough (and shouldn't cause any problems).

I will try that in a package I maintain and I'll let you know what comes of it.
