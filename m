From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 03 Oct 2021 19:36:17 +0000
Message-ID: <107056.c933012501@nixpkgs.nixlore.dev>
In-Reply-To: <107056@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-933012501
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though `zlib ? null`, `hdf5` happens to default to support `zlib`.
`netcdf` expects the dependent `hdf5` to build with `zlib`, and throws an error when configuring if not.
Solution: Change `zlibSupport ? false` to `zlibSupport ? true` in `hdf5`

@doronbehar How does the change in `netcdf/default.nix` look like?
