From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: markdown transition fixes
Date: Sat, 31 Dec 2022 10:47:31 +0000
Message-ID: <208407.c1368198783@nixpkgs.nixlore.dev>
In-Reply-To: <208407@nixpkgs.nixlore.dev>
References: <208407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208407#issuecomment-1368198783
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible alternative to adding more `*MD` variants would be to treat `mdDoc` as a generic Markdown marker:
- `mkPackageOption pkgs (mdDoc "foobar")`
- `mkAliasOptionModule [ "old" ] (mdDoc [ "new" ])` or something (this is probably terrible)

Independently from this PR, we probably want to make `_module.*`'s visibility opt-in anyway: see https://github.com/NixOS/nixos-search/pull/528. Standalone NixOS module docs like https://nix-community.github.io/home-manager/nixos-options.html don't really need to include `_module.args`. In fact I think ideally `_module.*` options should be documented somewhere in the main NixOS manual rather than in the "configuration options" annex. But for now, maybe we can just use `specialArgs._moduleVisible` and set `_module.*.visible` based on that?
