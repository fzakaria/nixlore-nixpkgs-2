From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: propagate dependencies
Date: Sat, 04 Feb 2023 21:24:48 +0000
Message-ID: <214417.c1416853518@nixpkgs.nixlore.dev>
In-Reply-To: <214417@nixpkgs.nixlore.dev>
References: <214417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214417#issuecomment-1416853518
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was working until around `e3945057be467f32028ff6b67403be08285ad8c8`. Unless for static linking, propagating all private libs shouldn't be needed (if static, all build inputs are propagated automatically). I'm currently tracking down a similar issue, and here's a simple way to reproduce:

```bash
nix-shell --pure -E 'with import ./. {}; runCommandCC "test" { buildInputs = [ nix ]; } ""' --run "echo \"int main(){}\">test.cpp; g++ -lnixstore test.cpp"
```

However, building the same thing in a sandboxed build works just fine:

```bash
nix-build -E 'with import ./. {}; runCommandCC "test" { buildInputs = [ nix ]; } "echo \"int main(){}\">test.cpp; g++ -lnixstore -o $out test.cpp"'
```

The regression occurred between ea692c2ad1afd6384e171eabef4f0887d2b882d3 and e3945057be467f32028ff6b67403be08285ad8c8.
