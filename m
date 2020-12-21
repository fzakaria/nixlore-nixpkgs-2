From: "murmuur22" <murmuur22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CraftOS Emulator
Date: Mon, 21 Dec 2020 13:41:48 +0000
Message-ID: <107307.c748979188@nixpkgs.nixlore.dev>
In-Reply-To: <107307@nixpkgs.nixlore.dev>
References: <107307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107307#issuecomment-748979188
X-GitHub-Login: murmuur22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some code from user u/arienh4 on the nixos subreddit who helped me out with this. I have no idea how to do this so I don't know what it means but it might be helpful for people who do. 

```nix
{ stdenv, fetchFromGitHub, poco, openssl, SDL2, SDL2_mixer }:

stdenv.mkDerivation rec {
  name = "craftos-pc-${version}";
  version = "2.4.5";
  src = fetchFromGitHub {
    owner = "MCJack123";
    repo = "craftos2";
    rev = "eeb9656cd8dd163b94082761197a784819bf2108";
    sha256 = "00a4p365krbdprlv4979d13mm3alhxgzzj3vqz2g67795plf64j4";
  };

  craftos2-lua = fetchFromGitHub {
    owner = "MCJack123";
    repo = "craftos2-lua";
    rev = "c4dbbac1cf5341dd74ddaec3135425886859d18d";
    sha256 = "13bxsb7xayj8i9b6c78bzy9rpfgy032b7cwh1cgb8443d36whjj3";
  };

  buildInputs = [ poco openssl SDL2 SDL2_mixer ];

  preBuild = ''
    cp -R ${craftos2-lua}/* ./craftos2-lua/
    chmod -R u+w ./craftos2-lua
    make -C craftos2-lua linux
  '';

  installPhase = ''
    mkdir -p $out/bin
    DESTDIR=$out/bin make install
  '';
}
```
