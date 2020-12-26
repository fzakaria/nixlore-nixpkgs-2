From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper has missing libraries
Date: Sat, 26 Dec 2020 17:53:13 +0000
Message-ID: <105961.c751379752@nixpkgs.nixlore.dev>
In-Reply-To: <105961@nixpkgs.nixlore.dev>
References: <105961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105961#issuecomment-751379752
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, `nix run nixpkgs#hyper` and `nix-build <nixpkgs> -A hyper` failed because of the missing GTK and atk libraries. I needed to add `at-spi2-atk` to the `makeLibraryPath` list to make it work.

Isn't this package definition odd? Why does it use `makeLibraryPath` at all? And why doesn't it use `wrapGAppsHook`?
