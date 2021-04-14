From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Wed, 14 Apr 2021 19:42:47 +0000
Message-ID: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to provide a system for packaging projects built with rebar3. It also aims to make it easier to use nix while working on a project. Before putting any more work into this I would be grateful for any feedback on the general direction!

As a demonstration I have used it to package `erlang-ls`, as well as for packaging `rebar3` itself. The problems it solves are

### Providing a `rebar3WithPlugins` derivation
It was necessary to patch `rebar3` to achieve this, explanations of why are in comments in the code. You can use it like this `rebar3WithPlugins { plugins = [ beamPackages.pc ]; }`. 

It would be more useful if we packaged more plugins. Building the `erlang_ls` derivation complains about a few missing plugins but they don't seem to be essential for the build, still it would be nice to have them.
 
### Fetching/declaring dependencies without using `downloadPhase`
This is done by means of a small rebar3 plugin, which outputs a nix derivation. An example of usage can be seen in the updateScripts for erlang-ls and rebar3.

## Work yet to do
- [ ] Factor out common parts of derivations (maybe merge with buildRebar3)
- [ ] Improve the nix
- [ ] Expand on how this can be useful while working on a project (eg. compiling deps in a separate derivation and providing them via ERL_LIBS)

# Update 2021-05-07 

For now I've reduced the scope of this PR to just adding `rebar3WithPlugins` (see discussion in thread)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119452
base-commit: 1d75f482edd13c89c578a92e66c5d459b039f20b
