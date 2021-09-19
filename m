From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.1.6 -> 2.4.0
Date: Sun, 19 Sep 2021 21:46:02 +0000
Message-ID: <138102.c922541852@nixpkgs.nixlore.dev>
In-Reply-To: <138102@nixpkgs.nixlore.dev>
References: <138102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138102#issuecomment-922541852
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build 2.4.0 locally:

> building '/nix/store/nkxi674x6xy1nj70fknbp0c54kqnqjy9-chezmoi-2.4.0.drv'...
> unpacking sources
> unpacking source archive /nix/store/jwl1jd4zbf63xhd235hb8y47fgwhdg4b-source
> source root is source
> patching sources
> configuring
> building
> Building subPackage ./.
> package github.com/twpayne/chezmoi/v2: build constraints exclude all Go files in /tmp/nix-build-chezmoi-2.4.0.drv-0/source

When I build 2.1.6 locally, it still builds `subPackage ./.`, but does not print the exclude error.

I found a bug with similar error linked back to https://github.com/golang/go/issues/24068 which says this is related to CGO being disabled.  Perhaps chezmoi has added some non Go deps.
