From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: handle codeload.github.com uris in IFD mode
Date: Wed, 06 Oct 2021 12:26:14 +0000
Message-ID: <136922.c936138446@nixpkgs.nixlore.dev>
In-Reply-To: <136922@nixpkgs.nixlore.dev>
References: <136922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136922#issuecomment-936138446
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codeload urls _are_ working, but only for the hydra mode, where the missing hashes of the tarballs can be added.
In IFD-mode, we can't use fetchurl, because we are missing the hash. But we have the rev, so we can use builtins.fetchGit.

element-desktop or schildichat-desktop can be used as an example: https://github.com/SchildiChat/element-desktop
