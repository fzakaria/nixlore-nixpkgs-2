From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Tue, 11 Oct 2022 07:04:08 +0000
Message-ID: <192218.c1274182040@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1274182040
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, these are definitely missing. Can you try adding these to the derivation?

I don't use Macs at all, but `xcode-select` seems to be provided by `xcbuild` and other derivations add it to `nativeBuildInputs` with:

      ++ optionals stdenv.isDarwin [ xcbuild ];

Unzip should probably be added just next to xcbuild:

      ++ optionals stdenv.isDarwin [ unzip xcbuild ];
