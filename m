From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Fri, 17 Mar 2023 22:59:35 +0000
Message-ID: <219349.c1474491421@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#issuecomment-1474491421
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made some improvements to your code. Please review and make any further changes to your pull request as you see fit.

You do not need to use `let` to define `src` and `version`. Additionally, there were several unused arguments including `fetchpatch`, `python3`, and `nix-update-script`.

Since we only need one file from the repository, we could use a sparse checkout. However, the repository is quite small so I'm unsure if it's worth the effort.

If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.  See https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming for reference.

```nix
{
  lib
, stdenvNoCC
, fetchFromGitHub
}:

# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
stdenvNoCC.mkDerivation {
  pname = "mpv_seek-to";
  version = "unstable-2022-10-02";
  
  src = fetchFromGitHub {
      owner = "occivink";
      repo = "mpv-scripts";
      rev = "af360f332897dda907644480f785336bc93facf1";
      hash = "sha256-Rp795c3c73sT4Ws8PhzeQlSC9U6+mWcWe/Wtm8XzPaM=";
      sparseCheckout = [
        "scripts/seek-to.lua"
      ];
  };

  dontBuild = true;

  installPhase = ''
    install -Dm644 scripts/seek-to.lua $out/share/mpv/scripts/seek-to.lua
  '';

  passthru.scriptName = "seek-to.lua";

  meta = with lib; {
    description = "Mpv script for seeking to a specific position";
    homepage = "https://github.com/occivink/mpv-scripts";
    license = licenses.unlicense;
    platforms = platforms.all;
    maintainers = with maintainers; [ nicoo ];
  };
}

```
