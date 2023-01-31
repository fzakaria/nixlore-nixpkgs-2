From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino fails to build on aarch64-darwin
Date: Tue, 31 Jan 2023 20:24:09 +0000
Message-ID: <213828.c1411016043@nixpkgs.nixlore.dev>
In-Reply-To: <213828@nixpkgs.nixlore.dev>
References: <213828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213828#issuecomment-1411016043
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my random guess:

From logs, error seems to be:
* `Package libpcre2-8 was not found in the pkg-config search path.`

* At Debian: https://packages.debian.org/stretch/libpcre2-dev
  - dep: [libpcre2-8-0](https://packages.debian.org/stretch/libpcre2-8-0) (= 10.22-3)

At nixpkgs, seems to be package: `pcre2`

My initial guess would be to replace `pcre` with `pcre2` at:
* pkgs/applications/networking/instant-messengers/dino/default.nix

And try to build it.

I cannot build for `aarch64-darwin`. So I cannot test it.

In case that works for you, open a PR fixing it.
