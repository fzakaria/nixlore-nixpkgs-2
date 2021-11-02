From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 18:36:28 +0000
Message-ID: <144197.c958026445@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958026445
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be so kind as to check whether these build on master for me?

All but nix-du are failing on master.

* dydisnix is failing because of libressl, which has some discussion in #142232.
* nix-index doesn’t recognize my system (`Invalid configuration `arm64-apple-darwin21.1.0': machine `arm64-apple' not recognized`).
* nix-serve fails because of nix-perl, which is trying to link against `/System/Library/Frameworks/Security.framework/Versions/A/Security`, which doesn’t exist on disk (macOS 12.0.1).
* nix-simple-deploy fails because it depends on nix-serve.
