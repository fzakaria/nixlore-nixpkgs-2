From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:29:36 +0000
Message-ID: <107768.c751534821@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751534821
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm a bit confused about:

This should use fetchFromGitHub:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/bash/bash-completion/default.nix#L14 

Which does seem to want to use the tar.gz:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L31

I would guess that the tarball silently drops some files (e.g. one the multiple colliding ones, the latest one just wins) and that's why we end up with a bad output hash
