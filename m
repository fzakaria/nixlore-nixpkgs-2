From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] elk7: 7.5.1 -> 7.10.2
Date: Mon, 30 Aug 2021 04:13:37 +0000
Message-ID: <136137.c908002651@nixpkgs.nixlore.dev>
In-Reply-To: <136137@nixpkgs.nixlore.dev>
References: <136137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136137#issuecomment-908002651
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136137` at b87ec9d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- elasticsearch7 <https://gist.github.com/5d78b4daf624a1f069716d1859149c40>
- filebeat7 <https://gist.github.com/250b27ddbb81e3bcc9c93cdebf4f35cf>
- heartbeat7 <https://gist.github.com/493dc55832aba888cce07f3134153f82>
- journalbeat7 <https://gist.github.com/565fced2278a8cf8f5d4bfdf3e05f70b>
- kibana7 <https://gist.github.com/49d9758aaaa4ee32153f1787337ba32a>
- metricbeat7 <https://gist.github.com/d6ae47fb4a861c8e1b0c50c75c18b710>
- packetbeat7 <https://gist.github.com/2a82a28d47f2763e36b40276998ea958>

  4 packages built successfully:

- elasticsearch7-oss
- kibana7-oss
- logstash7
- logstash7-oss

  10 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/search/elasticsearch/7.x.nix:40:15:
```
   |
40 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `elk7Version`.
Near pkgs/tools/misc/logstash/7.x.nix:1:3:
```
  |
1 | { elk7Version
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/7.x.nix:56:3:
```
   |
56 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/logstash/7.x.nix:31:3:
```
   |
31 |   buildInputs = [
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/misc/logstash/7.x.nix:16:3:
```
   |
16 |   name = "logstash-${optionalString (!enableUnfree) "oss-"}${version}";
   |   ^
```
Near pkgs/tools/misc/logstash/7.x.nix:15:3:
```
   |
15 |   version = "7.9.3";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/logging/beats/7.x.nix:4:3:
```
  |
4 |   name = "${package}-${version}";
  |   ^
```
Near pkgs/misc/logging/beats/7.x.nix:5:3:
```
  |
5 |   version = elk7Version;
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/kibana/7.x.nix:49:3:
```
   |
49 |   installPhase = ''
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/misc/kibana/7.x.nix:32:3:
```
   |
32 |   name = "kibana-${optionalString (!enableUnfree) "oss-"}${version}";
   |   ^
```
Near pkgs/development/tools/misc/kibana/7.x.nix:33:3:
```
   |
33 |   version = elk7Version;
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136137` at b87ec9d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- filebeat7 <https://gist.github.com/b1e61780bdd4df9868e59d091ce083d7>
- heartbeat7 <https://gist.github.com/1c09ab90178db5173eac816380464b1a>
- journalbeat7 <https://gist.github.com/ec042714172a7b15ace61c7ab0bde276>
- metricbeat7 <https://gist.github.com/33619526c0b1380c59a07c65adeb9a0d>
- packetbeat7 <https://gist.github.com/cad52e19cc522235b2d82b2154cc445f>

  2 packages built successfully:

- logstash7
- logstash7-oss

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/logging/beats/7.x.nix:4:3:
```
  |
4 |   name = "${package}-${version}";
  |   ^
```
Near pkgs/misc/logging/beats/7.x.nix:5:3:
```
  |
5 |   version = elk7Version;
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
