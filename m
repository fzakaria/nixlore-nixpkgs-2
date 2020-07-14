From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: matrix-dimension
Date: Tue, 14 Jul 2020 11:07:44 +0000
Message-ID: <93095.c658119007@nixpkgs.nixlore.dev>
In-Reply-To: <93095@nixpkgs.nixlore.dev>
References: <93095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93095#issuecomment-658119007
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave node2nix a try with this project and one library called sharp, an image processing library, tries to download it's dependencies during build time.

You can try adding libvips [as a build input][node2nix-native-dep] and see whether sharp's install script detects and uses it instead of trying to download its own copy. Otherwise, I think you'll have to patch sharp to disable this behaviour.

[node2nix-native-dep]: https://github.com/svanderburg/node2nix#adding-unspecified-dependencies
