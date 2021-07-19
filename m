From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Mon, 19 Jul 2021 15:23:02 +0000
Message-ID: <130630.r709682835@nixpkgs.nixlore.dev>
In-Reply-To: <130630@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#pullrequestreview-709682835
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is no reference to this derivation, so it never gets called.
Add it to `pkgs/top-level/all-packages`, for example like this:
`telescope = callPackage ../applications/networking/browsers/telescope { }; `

For new packages, you need to set a maintainer. Add yourself to `maintainers/maintainers-list.nix` in a separate commit, formatted as `maintainers: add <your name>`. Afterwards, you can add the `meta.maintainers` attribute to your derivation. See [yafetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/yafetch/default.nix#L27) for reference, for example.

nixpkgs also has some fairly strict guidelines regarding commits, you should squash them into 1 formatted as `pkg: init at <version>`. Do note that the maintainer list addition would need a seperate commit as well.

If you have any further questions, feel free to ask :heart:
