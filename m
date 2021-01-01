From: "epigramengineer" <epigramengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Saleor
Date: Fri, 01 Jan 2021 19:15:46 +0000
Message-ID: <107522.c753370144@nixpkgs.nixlore.dev>
In-Reply-To: <107522@nixpkgs.nixlore.dev>
References: <107522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107522#issuecomment-753370144
X-GitHub-Login: epigramengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening this, would still be desirable to have in a pure nix service installation outside of a docker deployment. Have attempted to build a derivation myself, but I have no idea what I'm doing when it comes to services like this.

```
{ stdenv, fetchFromGitHub, python3 }:

stdenv.mkDerivation rec {
  pname = "saleor";
  version = "2.11.4";

  src = fetchFromGitHub {
    owner = "mirumee";
    repo = pname; 
    rev = "f5b2d1e018a96c1bce0066d1d93e582ec262da50";
    sha256 = ???
  };

  buildInputs = [ python3 ];

  meta = with stdenv.lib; {
    description = "Saleor; A headless, GraphQL-first e-commerce platform delivering ultra-fast, dynamic and personalized shopping experiences.";
    homepage = "https://saleor.io";
    license = licenses.bsd3;
    platforms = platforms.unix;
  };
}
```
