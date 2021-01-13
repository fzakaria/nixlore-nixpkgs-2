From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Wed, 13 Jan 2021 18:28:33 +0000
Message-ID: <109270.c759635496@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-759635496
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the [GitHub readme](https://github.com/michaelherger/Spotty-Plugin) of the Spotty plugin, I discovered that the `spotty` helper application is maintained in a separate [repository](https://github.com/michaelherger/spotty).

The `Bin` directory in the plugin's original repository also contains [some notes](https://github.com/michaelherger/Spotty-Plugin/blob/master/Bin/README.md) on how these helper binaries are supposed to be built on different architectures.

Since the text from the plugin settings page (cf. the original issue description) lists nix store paths before anything else, I'll try to write a new nix derivation expression that builds such a binary on the current architecture and can be included as a build input in the `slimserver` derivation.

If I'm successful, I hope this would lead the server to try executing this binary first, effectively replacing the binaries distributed by the plugin itself. If so, my suggestion would be to introduce a new option to toggle this dependency.
