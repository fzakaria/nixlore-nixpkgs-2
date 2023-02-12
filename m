From: "ehwat" <ehwat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaTeX only finds fonts in the last directory of OSFONTDIR
Date: Sun, 12 Feb 2023 01:44:58 +0000
Message-ID: <215857.c1426918040@nixpkgs.nixlore.dev>
In-Reply-To: <215857@nixpkgs.nixlore.dev>
References: <215857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215857#issuecomment-1426918040
X-GitHub-Login: ehwat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kpathsea only decends into subdirectories¹ when recursion is requested by suffixing the path with `//`.  It happens to recurse into the last directory in `$OSFONTDIR` because it acually searches in the  paths specified via the `OPENTYPEFONTS` option, which defaults to  `$TEXMFDOTDIR;$TEXMF/fonts/{opentype,truetype}//;$OSFONTDIR//`.

Using `builtins.concatStringsSep "//:"` should work.

[1] As a sidenote, kpathsea has the amazing feature to only recurse into symlinked directories when they also have "real" sibling directories. The rationale was that in the 80s this could measurably improve performance since checking for real subdirectories is cheaper (one checks whether `st_nlink` in `stat(2)` is larger than 2.). Surely this does not cause any problems in nixpkgs, right?
