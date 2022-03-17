From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Thu, 17 Mar 2022 17:34:30 +0000
Message-ID: <161548.r913438768@nixpkgs.nixlore.dev>
In-Reply-To: <161548@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#pullrequestreview-913438768
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before
```
nix-repl> mkSaneConfig { paths = [pkgs.sane-backends]; disabledDefaultBackends = ["v4l"]; }
«derivation /nix/store/v9p7cycmpa68d2ngmphd8v158qafk8b7-sane-config.drv»
```
and produces `out`

after
```
nix-repl> mkSaneConfig { paths = [pkgs.sane-backends]; disabledDefaultBackends = ["v4l"]; }
"/nix/store/z29m4sic7mx7m46y4xvlmmszg74lwb14-sane-configif [ -e \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/lib/sane\" ]; then\n  find \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/lib/sane\" -maxdepth 1 -not -type d | while read backend; do\n    symlink \"$backend\" \"$out/lib/sane/$(basename \"$backend\")\"\n  done\nfi\n\nif [ -e \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/etc/sane.d\" ]; then\n  find \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/etc/sane.d\" -maxdepth1 -not -type d | while read conf; do\n    name=\"$(basename $conf)\"\n    if [ \"$name\" = \"dll.conf\" ] || [ \"$name\" = \"saned.conf\" ] || [ \"$name\" = \"net.conf\" ]; then\n      cat \"$conf\" >> \"$out/etc/sane.d/$name\"\n    else\n      symlink \"$conf\" \"$out/etc/sane.d/$name\"\n    fi\n  done\nfi\n\nif [ -e \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/etc/sane.d/dll.d\" ]; then\n  find \"/nix/store/34za0pidcxqdlz2kwz3dc4vbmva4wyh0-sane-backends-1.0.32/etc/sane.d/dll.d\" -maxdepth 1 -not -type d | while read conf; do\n    symlink \"$conf\" \"$out/etc/sane.d/dll.d/$(basename $conf)\"\n  done\nfi\ngrep -q 'v4l' $out/etc/sane.d/dll.conf || { echo 'v4l is not a default plugin in $SANE_CONFIG_DIR/dll.conf'; exit 1; }\nsubstituteInPlace $out/etc/sane.d/dll.conf --replace 'v4l' '# v4l disabled in nixos config'\n"
```

maybe something to do with the way it is called
