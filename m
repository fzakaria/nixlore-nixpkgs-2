From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam supported platforms excludes macOS
Date: Fri, 16 Sep 2022 16:22:28 +0000
Message-ID: <191512.c1249556418@nixpkgs.nixlore.dev>
In-Reply-To: <191512@nixpkgs.nixlore.dev>
References: <191512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191512#issuecomment-1249556418
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable to me. The list of supported platforms came from https://github.com/NixOS/nixpkgs/pull/34532, which doesn't mention MacOS, only that the package failed to build on aarch64-linux. I was locally able to build it on aarch64-darwin, so the restriction doesn't seem to be needed for MacOS.

You can open a PR that adds `platforms.darwin` (which is a list) to the platforms list (in Nix, `++` is the list concatenation operator), following the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
