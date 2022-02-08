From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform: override* attributes do not work on result of terraform.withPlugins
Date: Tue, 08 Feb 2022 14:23:48 +0000
Message-ID: <158620.c1032664449@nixpkgs.nixlore.dev>
In-Reply-To: <158620@nixpkgs.nixlore.dev>
References: <158620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158620#issuecomment-1032664449
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic is somewhat confusing. Currently debugging this, I have changed the definition of the `overrideAttrs` override as such:

```nix
# original definition
overrideAttrs = f:
  (pluggable (terraform.overrideAttrs f)).withPlugins plugins;

# debug definition
overrideAttrs = f:
let
  overridden = builtins.trace ("orig: ${terraform.fnord or "missing"}") terraform.overrideAttrs f;
  intermediate = builtins.trace ("overridden: ${overridden.fnord or "missing"}") (pluggable overridden);
  final = builtins.trace ("im: ${intermediate.fnord or "missing"}") intermediate.withPlugins plugins;
in builtins.trace ("final: ${final.fnord or "missing"}") final;
```

which tells me at which "stage" the values get lost.

Trying with different settings:

```nix
# overriding plain terraform (no plugins)
nix-repl> terraform.overrideAttrs(_: { fnord = "42"; })
trace: orig: missing
trace: overridden: 42
trace: im: 42
trace: final: 42
«derivation /nix/store/yxapdfw0slb5qh02pmmwl77hi306s2cz-terraform-1.1.5.drv»
```

This works fine, but it's also the code path that short circuits since no plugin wrapper is needed.

```nix
# overriding, but manually specifying zero plugins
nix-repl> (terraform.withPlugins(_: [])).overrideAttrs(_: { fnord = "42"; }) 
trace: orig: missing
trace: overridden: 42
trace: im: 42
trace: final: 42
«derivation /nix/store/yxapdfw0slb5qh02pmmwl77hi306s2cz-terraform-1.1.5.drv»
```

This seems to hit the same code path as above (checking `actualPlugins` against `[]`).

```nix
nix-repl> (terraform.withPlugins(p: [ p.null ])).overrideAttrs(_: { fnord = "42"; })
trace: orig: missing
trace: overridden: 42
trace: im: 42
trace: final: missing
«derivation /nix/store/jm2jfyd8mfkib82ypc6g09i9d1lyqmk8-terraform-1.1.5.drv»
```

Bingo, it disappears in the final application of `withPlugin`, which is only used if plugins are specified. Investigating further ...
