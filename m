From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 08 May 2025 20:41:37 +0000
Message-ID: <257943.r2826263564@nixpkgs.nixlore.dev>
In-Reply-To: <257943@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#pullrequestreview-2826263564
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a bit more while trying to test this:

filetote specifies a requirement of poetry-core<2.0.0, but in nixpkgs poetry-core is more recent. Adding something like
```
  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
  '';
```
makes `beetsPackages.filetote` build.

***

The other problem I encountered is that when trying to build a beets that includes filetote with something along the lines of this:
```sh
nix-build -E 'with import ./. { }; beets.override { pluginOverrides.filetote = { enable = true; propagatedBuildInputs = [ beetsPackages.filetote ]; }; }'
```
This failed while building beets with
```
Found duplicated packages in closure for dependency 'beets':
  beets 2.1.0 (/nix/store/lfddw97nwgkfnhnjbpzjll5rg3yk49qn-beets-2.2.0)
    dependency chain:
      this derivation: /nix/store/lfddw97nwgkfnhnjbpzjll5rg3yk49qn-beets-2.2.0
  beets 2.1.0 (/nix/store/2i3m513c4wq77mgwa95cp49y9gwl4k1q-beets-2.2.0)
    dependency chain:
      this derivation: /nix/store/lfddw97nwgkfnhnjbpzjll5rg3yk49qn-beets-2.2.0
      ...depending on: /nix/store/ypj05sj3wzcsaj0p08f51p5xyhrid9vn-beets-filetote-1.0.0
      ...depending on: /nix/store/2i3m513c4wq77mgwa95cp49y9gwl4k1q-beets-2.2.0
```
