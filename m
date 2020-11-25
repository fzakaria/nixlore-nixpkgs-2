From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebar3 build failing with erlangR23
Date: Wed, 25 Nov 2020 02:32:04 +0000
Message-ID: <104842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104842
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error using the function `nixpkgs.beam.packagesWith nixpkgs.beam.interpreters.erlangR23`
```
src/r3_hex_api.erl:43: Warning: http_uri:encode/1 is deprecated and will be removed in OTP 25; use use uri_string functions instead
src/r3_hex_api.erl:92: Warning: http_uri:encode/1 is deprecated and will be removed in OTP 25; use use uri_string functions instead

Generated hex app
error: --- Error --- nix-daemon
builder for '/nix/store/n9znrddszpn8rmwjs7vcf6v6g17b7dfg-rebar3-3.12.0.drv' failed with exit code 1; last 10 log lines:
  bootstrap:677: Warning: http_uri:decode/1 is deprecated and will be removed in OTP 25; use use uri_string functions instead
  Dependency providers already exists
  Dependency getopt already exists
  Dependency cf already exists
  Dependency erlware_commons already exists
  Dependency parse_trans already exists
  Dependency certifi already exists
  src/r3_hex_api.erl:43: Warning: http_uri:encode/1 is deprecated and will be removed in OTP 25; use use uri_string functions instead
  src/r3_hex_api.erl:92: Warning: http_uri:encode/1 is deprecated and will be removed in OTP 25; use use uri_string functions instead
error: --- Error ------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/3km0b29lhmrqgf85z26ivk55vyg7sf2b-union-0.3.8.drv' failed to build
```
I'm running macOS, not sure if it matters.
It looks like the error is in the bootstrapper, however, I couldn't find anything related to http_uri in the bootstrapper.
I noticed that rebar has been updated to 3.14, I haven't tested with that version.

If you need exactly what command I'm running, I'm using this [repo](https://github.com/hauleth/nix-elixir)'s overlay to `buildMix'`. In the following way.
```
let
  mixOverlay =
    builtins.fetchGit { url = "https://github.com/hauleth/nix-elixir.git"; };
  nixpkgs =
    import <nixpkgs-unstable> { overlays = [ (import mixOverlay) ]; };
  packages = nixpkgs.beam.packagesWith nixpkgs.beam.interpreters.erlangR23;

in packages.buildMix' {
  pname = "union";
  src = builtins.fetchGit {
    url = "ssh://git@github.com/happysalada/union";
    rev = "5c1253231b7d37a45e14671ff37888173980e082";
  };
  version = "0.3.8";
}
```
the union repo is private, but any elixir project instead should work I think.

**Notify maintainers**

@gleber @tazjin

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104842
