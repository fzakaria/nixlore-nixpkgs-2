From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requesting Tor Browser (TBB) from source
Date: Fri, 10 Nov 2023 22:01:42 +0000
Message-ID: <188920.c1806493573@nixpkgs.nixlore.dev>
In-Reply-To: <188920@nixpkgs.nixlore.dev>
References: <188920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188920#issuecomment-1806493573
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't get particularly far: 
```nix
{
  lib,
  stdenv,
  buildMozillaMach,
  wrapFirefox,
  fetchgit,
}:
buildMozillaMach rec {
  pname = "tor-browser-bundle";
  version = "115.4.0"; # version determines the patches applied by buildMozillaMach

  src = fetchgit {
    url = "https://gitlab.torproject.org/tpo/applications/tor-browser.git";
    rev = "aa90395e3ee52897434d71254d0df48c1582befe";
    hash = "sha256-0/K0sJIYwHNXx0rOn+pLtGhlnJ+Mm19Ear7UEPqNrZM=";
  };

  binaryName = "tor-browser";
  applicationName = "TOR Browser";

  meta = { };
}
```

Throws `ERROR: --with-base-browser-version is required for Base Browser and derived browsers.`
