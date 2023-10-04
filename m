From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Wed, 04 Oct 2023 01:25:26 +0000
Message-ID: <257827.c1745986688@nixpkgs.nixlore.dev>
In-Reply-To: <257827@nixpkgs.nixlore.dev>
References: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827#issuecomment-1745986688
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know how to make `DLSUFFIX` work but `pkgs.hostPlatform.extensions.sharedLibrary` works great like:
```nix
{ lib, stdenv, fetchFromGitHub, postgresql, hostPlatform }:

stdenv.mkDerivation rec {
  pname = "periods";
  version = "1.2.2";

  src = fetchFromGitHub {
    owner = "xocolatl";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-ezt+MtDqPM8OmJCD6oQTS644l+XHZoxuivq0PUIXOY8=";
  };

  buildInputs = [ postgresql ];

  installPhase = ''
    install -D -t $out/lib *${hostPlatform.extensions.sharedLibrary}
    install -D -t $out/share/postgresql/extension *.sql
    install -D -t $out/share/postgresql/extension *.control
  '';

  meta = with lib; {
    description = "PostgreSQL extension implementing SQL standard functionality for PERIODs and SYSTEM VERSIONING";
    homepage = "https://github.com/xocolatl/periods";
    maintainers = with maintainers; [ ivan ];
    platforms = postgresql.meta.platforms;
    license = licenses.postgresql;
    broken = versionOlder postgresql.version "9.5";
  };
}
```
I guess we need to apply that for all extensions. Not sure if `.dylib` libs are generated for pg <= 15, so it should be applied conditionally.
