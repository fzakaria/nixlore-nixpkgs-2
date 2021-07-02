From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: contents completely replaces /bin
Date: Fri, 02 Jul 2021 22:41:37 +0000
Message-ID: <129007.c873289114@nixpkgs.nixlore.dev>
In-Reply-To: <129007@nixpkgs.nixlore.dev>
References: <129007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129007#issuecomment-873289114
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With overlays, the last layer wins. In this case, that's the "customization layer" aka `contents` layer, where `/bin` is a symlink to 
a store path.

It seems that `contents` should be a function of the base image, at least conceptually. We'll probably want to do the merging in fakeroot.

`contents` should be redesigned regardless: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755246646
