From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 17:43:05 +0000
Message-ID: <209371.c1377625713@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1377625713
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this env var a lot better than the generic one used before but I'm still not convinced users should have the wrapped gzip in their closures.

> Why not have a wrapped gzip in stdenv and an unwrapped gzip everywhere else?

Well this is by far not the first time we add a magic environment variable that influences the runtime behavior. I don't think it's that much of an issue really

Anyway the `gzip` in a `nix-shell` comes from `stdenv` (meaning `pkgs/stdenv/generic/common-path.nix`), unless you explicity pull it in I guess). It would be wrapped either way. So if we implement your suggestion, the `gzip` exposed in top level `pkgs` would be different from the one in a `nix-shell`, which might be surprising. But maybe we can live with that?
