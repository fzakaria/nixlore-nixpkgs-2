From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.platformsh: init at 3.78.0
Date: Sun, 24 Apr 2022 08:04:59 +0000
Message-ID: <169938.r951168018@nixpkgs.nixlore.dev>
In-Reply-To: <169938@nixpkgs.nixlore.dev>
References: <169938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169938#pullrequestreview-951168018
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey,

This seems like a great tool to have in Nix, but I would question if it's really a "PHP Package", just because it's "built on PHP" doesn't make it a "PHP Package".

This tool doesn't seem to care if it's running on php74, php80 or php81, Therefore we don't really need to package three different versions of it either.

So I think the main package declaration should belong somewhere else... maybe `pkgs/applications/misc/`. Then it shouldn't be part of `php.packages` either, I think we should put it directly in `pkgs/top-level/all-packages.nix`.

This way it's easier to discover and we only ship one version of it.
