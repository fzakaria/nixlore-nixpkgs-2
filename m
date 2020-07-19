From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sun, 19 Jul 2020 08:37:48 +0000
Message-ID: <93327.c660609777@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-660609777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something but what's even the point of having a functional packaging system when you can't reproduce the inputs? [...]

You can.  Just check out the historic nixpkgs commit you want and you will reproduce the build, including all the old dependencies, etc.  I've done repo-wide `git bisect` over long history periods, multiple times, it's really nice.  (Most tarballs should get mirrored on cache.nixos.org IIRC and old binary builds are there as well.)  Note that typically those packages will depend on vulnerable OpenSSL, for example.  **If** that's what you want... I expect you mainly need a tool that will find you a suitable nixpkgs revision (some of the linked ones perhaps).
