From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: catdoc: empty output on macOS
Date: Tue, 10 Aug 2021 23:36:08 +0000
Message-ID: <133440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133440
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not at all familiar with catdoc, but I was building a bunch of random stuff (on macOS) to test some tooling I'm working on and it coincidentally broke because the catdoc output in my store is empty.

I took a peek at hydra and it confirms that it produces output on Linux, but not on macOS:
- https://hydra.nixos.org/job/nixpkgs/trunk/catdoc.aarch64-linux/latest-finished
- https://hydra.nixos.org/job/nixpkgs/trunk/catdoc.x86_64-linux/latest-finished
- https://hydra.nixos.org/job/nixpkgs/trunk/catdoc.aarch64-darwin/latest-finished
- https://hydra.nixos.org/job/nixpkgs/trunk/catdoc.x86_64-darwin/latest-finished

The only packages I see that consume catdoc are [catdocx](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/catdocx/default.nix) and [recoll](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/search/recoll/default.nix), so they may both be subtly broken on macOS? catdoc doesn't have a listed maintainer, so I'm mentioning maintainers of catdocx and recoll in case they have a sense of whether it should work and just needs a fix, or should maybe get marked broken?
- recoll: @jcumming @kiyengar
- catdocx: @michalrus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133440
