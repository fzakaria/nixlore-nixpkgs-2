From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2020.09.01 -> 2021.08.28
Date: Sat, 28 Aug 2021 12:12:18 +0000
Message-ID: <136029.c907618136@nixpkgs.nixlore.dev>
In-Reply-To: <136029@nixpkgs.nixlore.dev>
References: <136029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136029#issuecomment-907618136
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136029` at 780ff2f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- kakoune
- kakoune-unwrapped
- kakounePlugins.kak-plumb

--------

Result of `nixpkgs-review pr 136029` at 780ff2f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- kakoune
- kakoune-unwrapped
- kakounePlugins.kak-plumb

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

asciidoc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/kakoune/default.nix:15:3:
```
   |
15 |   buildInputs = [ ncurses asciidoc docbook_xsl libxslt ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/editors/kakoune/default.nix:15:3:
```
   |
15 |   buildInputs = [ ncurses asciidoc docbook_xsl libxslt ];
   |   ^
```
