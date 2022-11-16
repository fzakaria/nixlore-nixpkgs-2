From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Wed, 16 Nov 2022 13:17:46 +0000
Message-ID: <201189.c1317007224@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1317007224
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue was that nix copies the symlink to the store, instead of the content of the file. Here is a version that works:
```
# hello.nix
with (import <nixpkgs> {});

stdenv.mkDerivation rec {
  name = "test";
  src = (fetchgit {
    url = "https://git.savannah.gnu.org/git/hello.git";
    rev = "fab5dca74c099b1663dce30d9e11c2d83ecf3078";
    sha256 = "1p0pnwcbgf5aks0zd52k9xkkjn8pfmk475aq640cyd05f06zzlgi";
    fetchLFS = false;
    fetchSubmodules = false;
    deepClone = false;
    leaveDotGit = false;
  }).overrideAttrs (oldAttrs: { GIT_SSL_CAINFO = writeText "certificates.pem" (builtins.readFile "/etc/ssl/certs/ca-bundle.crt"); })
  ;

  installPhase = ''
    mkdir -p $out
    cat ${src}/README > $out/README
  '';
}
```
The problem with the platforms is that the system-wide certificates are not always in the same location. So hard-coding the path is not okay.
