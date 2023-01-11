From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Wed, 11 Jan 2023 11:30:06 +0000
Message-ID: <209374.c1378610841@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1378610841
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting, it might be nice to have that as a turnkey function like:
```nix
symlinkBinPath = paths: symlinkJoin { name = "bin-path"; inherit paths; };
```
```nix
"wrapProgram $out/bin/cmd --prefix PATH : ${symlinkBinPath [
  coreutils
  gnugrep
  git
]}"
```
