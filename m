From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: error: Ada compiler not installed on this system
Date: Tue, 26 Oct 2021 11:31:37 +0000
Message-ID: <142943.c951843786@nixpkgs.nixlore.dev>
In-Reply-To: <142943@nixpkgs.nixlore.dev>
References: <142943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142943#issuecomment-951843786
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding your short version, `nix-shell -p gnat` does not work well because it also pulls in the regular stdenv with the regular gcc without ada support. Try `which gcc`, you'll see it's from gcc-wrapper, not from gnat-wrapper. If you write a `shell.nix` like
```nix
with import <nixpkgs> { };
mkShellNoCC {
  buildInputs = [ gnat10 ];
}
```
you'll get the correct gcc from gnat. I didn't read your long version yet but let me know if you need more help.
