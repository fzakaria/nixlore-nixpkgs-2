From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flakes devShells recently broke with weird error
Date: Thu, 16 Sep 2021 21:30:15 +0000
Message-ID: <138157.c921267261@nixpkgs.nixlore.dev>
In-Reply-To: <138157@nixpkgs.nixlore.dev>
References: <138157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138157#issuecomment-921267261
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cause of this seems to be the Flake profile containing a `bashFunction` for `isMachO` which contains unescaped bytes which are not valid UTF-8 codepoints: https://github.com/NixOS/nix/issues/4984#issuecomment-920009845

That's correct, yeah.

See https://github.com/NixOS/nixpkgs/pull/138186 for a temporary fix while the Nix issue is figured out, and https://github.com/NixOS/nix/issues/5262 for details on the underlying Nix issue. (which I now realize is _possibly_ a duplicate of the issue you linked? Not sure.)
