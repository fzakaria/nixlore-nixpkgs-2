From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clips: 6.30 -> 6.31
Date: Mon, 25 Jan 2021 16:48:13 +0000
Message-ID: <109914.r575593212@nixpkgs.nixlore.dev>
In-Reply-To: <109914@nixpkgs.nixlore.dev>
References: <109914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109914#pullrequestreview-575593212
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I got clips-6.31 to build and run, but it doesn't seem like I can push to this PR, or to the auto-update/clips branch. Here's the replacement file. It also derives the URL from the version number.

```nix
{ stdenv, fetchurl }:

stdenv.mkDerivation rec {
  version = "6.31";
  pname = "clips";
  src = let v = builtins.replaceStrings [ "." ] [ "" ] version;
  in fetchurl {
    url =
      "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${v}.tar.gz";
    sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
  };
  buildPhase = ''
    make -C core
  '';
  installPhase = ''
    install -D -t $out/bin core/clips
  '';
  meta = with stdenv.lib; {
    description = "A Tool for Building Expert Systems";
    homepage = "http://www.clipsrules.net/";
    longDescription = ''
      Developed at NASA's Johnson Space Center from 1985 to 1996,
      CLIPS is a rule-based programming language useful for creating
      expert systems and other programs where a heuristic solution is
      easier to implement and maintain than an algorithmic solution.
    '';
    license = licenses.publicDomain;
    maintainers = [maintainers.league];
    platforms = platforms.linux;
  };
}
```
