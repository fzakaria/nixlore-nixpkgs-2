From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 30 Apr 2021 07:08:46 +0000
Message-ID: <93327.c829890691@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-829890691
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run some variation of this in a big `/nix/store` to build up a lookup table and write a tool that uses it to do the required mapping?

such a big /nix/store does not exist
only some versions are in public binary caches
build declarations can be impure so the hash would change

probably wont get better than
1\. try pinning the version with `overrideAttrs` ([wiki](https://nixos.wiki/wiki/Overlays#Overriding_a_version))
2\. if the old version requires a different build script, use lazamar's tool at https://lazamar.co.uk/nix-versions/ to find the corresponding nixpkgs version, and use the build script from there
2\.a. or, to save some disk space, download only the package's [subfolder](https://stackoverflow.com/questions/7106012/download-a-single-folder-or-directory-from-a-github-repo) from the old nixpkgs, and use `let some-package = pkgs.callPackage ./extra-pkgs/some-package {}; in { ... config ... }`
