From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2021.0 -> 2022.4
Date: Mon, 12 Dec 2022 07:21:44 +0000
Message-ID: <204643.c1346006175@nixpkgs.nixlore.dev>
In-Reply-To: <204643@nixpkgs.nixlore.dev>
References: <204643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204643#issuecomment-1346006175
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libplacebo` in Nixpkgs is 4.208.0, but actually the latest release is [5.229.1](https://code.videolan.org/videolan/libplacebo/-/tags/v5.229.1).

While it's trivial to fix `libplacebo` by adding `fetchSubmodules = true` and add package like `python3.pkgs.setuptools`, I find it **breaks `vlc`** in turn. **However**, if you read [`contrib/src/libplacebo/rules.mak`](https://code.videolan.org/videolan/vlc/-/blob/3.0.x/contrib/src/libplacebo/rules.mak) under VLC repository, you will find **they use libplacebo 0.2.1**, which is a [backport version](https://code.videolan.org/videolan/libplacebo/-/tags/v0.2.1) released 4 years ago.

Therefore, I think we should use `libplacebo` 0.2.1 for our [vlc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/vlc/default.nix#L128) package, and update the library in Nixpkgs to latest.
