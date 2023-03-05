From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Sun, 05 Mar 2023 22:16:40 +0000
Message-ID: <218171.r1325288867@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#pullrequestreview-1325288867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now this is rather unattractive. If you turn this on or we even bake it into the nixos module then people need to compile the software **and** compress the assets.

We already have the ``data`` output, why not move the entire postInstall step into passthru.data-compressed? Then we save one unnecessary recompilation of the software. In there we pass in the data output of the package itself, compress it and copy it to $out.

If we are going to start with precompression for more software then we want to do it like this because other software like grafana also runs tests and it takes a good 30m usually for me to recompile and compress.

Also my 2 cents on the option name: ``precompressAssets``.
