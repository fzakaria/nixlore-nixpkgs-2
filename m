From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Tue, 26 Sep 2023 10:34:43 +0000
Message-ID: <252769.c1735272135@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1735272135
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, yes. But in practice all dependencies are also packages in nixpkgs that just get referenced. Due to the pure evaluation of nix code in nixpkgs, you can't just do `pip install <whatever>` in a build script, because the inputs and outputs of a derivation (package in this case) must be known beforehand, which in turn means it has to be available in nixpkgs. This also means the build process of nixpkgs packages can't have internet access and can't download anything from build scripts. So, as a `qtile` package maintainer I could add specific version-pinned inputs (derivations) for `cairocffi` and `xcffib`, but then I would be duplicating the pre-existing packages in nixpkgs with slightly different inputs. In some cases, like `wlroots`, multiple versions are available in nixpkgs due to the incompatibilities between versions, but that's not the usual approach.
