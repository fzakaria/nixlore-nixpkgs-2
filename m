From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.unicorn fails to build on aarch64-darwin
Date: Thu, 24 Mar 2022 19:13:36 +0000
Message-ID: <165181.c1077969645@nixpkgs.nixlore.dev>
In-Reply-To: <165181@nixpkgs.nixlore.dev>
References: <165181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165181#issuecomment-1077969645
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the build on aarch64-darwin by explicitly providing `--plat-name` to `bdist_wheel` similar to how its done for Linux:

https://user-images.githubusercontent.com/156560/159992640-e8250173-e980-40f9-9647-e41b336114f5.png

I still don't have a perfect understanding of why bdist is pulling SDK 10.6 with aarch64 to create the tag; I guess this happens in some upstream python part of nix (which I don't really understand well yet).
