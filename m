From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug in Minio object storage server, devs of Minio suggest to upgrade
Date: Tue, 14 Jul 2020 08:46:17 +0000
Message-ID: <93086.c658055821@nixpkgs.nixlore.dev>
In-Reply-To: <93086@nixpkgs.nixlore.dev>
References: <93086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93086#issuecomment-658055821
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The the last GNU/Linux binary release at https://docs.min.io/docs/minio-quickstart-guide.html does fix the issue.

You can use 
```
minio = pkgs.stdenv.mkDerivation rec {
        name = "minio";
        src = pkgs.fetchurl {
          url = "https://dl.min.io/server/minio/release/linux-amd64/minio";
          sha256 = "1989sy47yz3vckfj4kv880s054js31ykl0npmizdlvrdjnhahaxn";
        };
        phases = ["installPhase" "patchPhase"];
        installPhase = ''
          mkdir -p $out/bin
          cp $src $out/bin/${name}
          chmod +x $out/bin/${name}
        '';
    };
```
before any version upgrade of the nixpkgs derivation.
