From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaleido
Date: Mon, 27 Oct 2025 08:04:01 +0000
Message-ID: <195960.c3449968051@nixpkgs.nixlore.dev>
In-Reply-To: <195960@nixpkgs.nixlore.dev>
References: <195960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195960#issuecomment-3449968051
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #455432 it won't anymore. I genuinely can't remember why `sbclPackages.cl-dejavu` was added to `buildInputs`, it seems like it was probably a mistake. It's then symlinked into in the `postInstall`, which is used to unvendor the fonts. Chances are it could be replaced with the `dejavu_fonts` package with a little bit of tweaking (I do seem to remember using `nix-locate` to find a package that contained the files I needed and picked one arbitrarily that fit the bill).

https://github.com/NixOS/nixpkgs/pull/454818 tried to remove a bunch of dependencies but it removed at least one that was required for kaleido to, well, work. I'll be happy to approve that one once it's fixed.
