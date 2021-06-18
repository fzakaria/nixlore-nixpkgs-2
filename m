From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra failure] attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
Date: Fri, 18 Jun 2021 12:15:45 +0000
Message-ID: <127274.c863995257@nixpkgs.nixlore.dev>
In-Reply-To: <127274@nixpkgs.nixlore.dev>
References: <127274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127274#issuecomment-863995257
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `passthru` attribute from [here](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/nixos/lib/testing-python.nix#L192) didn't get passed to the [actual functions](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/nixos/lib/testing-python.nix#L219-L230) generating the runner, as it was prior to this commit.
