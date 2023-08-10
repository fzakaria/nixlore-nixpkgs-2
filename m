From: "ovlach" <ovlach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Thu, 10 Aug 2023 20:55:55 +0000
Message-ID: <239390.c1673906506@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1673906506
X-GitHub-Login: ovlach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got a running package based on the app image. However I got some strange Javascript error at startup and icon theme in open file dialog is broken.
> 
> I am trying now to build it form source but I have issues with wxGTK32 which do not include the wx_webkit library by default. It seems to be linked to Mac support only but I don't find any explanation why.

PrusaSlicer and forks (included BambuStudio / OrcaSlicer) is compatible with wxGTK31 (best compatible). You need enable this https://github.com/ovlach/nix-orca-slicer/blob/main/wxGTK31.nix#L92-L93 . Also you will need some patches from original PrusaSlicer and some patches to ensure compatibility with new version of g++/gcc and libcereral (i make somes PR to OrcaSlicer, so some patches is already included in beta i think)
