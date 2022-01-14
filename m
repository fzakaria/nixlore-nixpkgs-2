From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv is broken on staging
Date: Fri, 14 Jan 2022 05:06:27 +0000
Message-ID: <154810.c1012780070@nixpkgs.nixlore.dev>
In-Reply-To: <154810@nixpkgs.nixlore.dev>
References: <154810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154810#issuecomment-1012780070
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not surprising that the error is different, the aarch64-darwin doesn't use a pure CoreFoundation build, so its stdenv won't depend on `curl`:
https://github.com/NixOS/nixpkgs/blob/bc59ba15b64d0a0ee1d1764f18b4f3480d2c3e5a/pkgs/top-level/darwin-packages.nix#L170-L189
