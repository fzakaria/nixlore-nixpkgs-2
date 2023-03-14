From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:53:30 +0000
Message-ID: <221109.r1338921475@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#pullrequestreview-1338921475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also needs
 - [ ] documentation (move to the manual)
 - [ ] tests:
   - `nixos/tests/all-tests.nix` can host a `toplevel` build constructed through this interface. Make sure that `nixosTest` and `nixos/release` nix files behave as expected.
   - you could use it in `nixos/lib/testing/nodes.nix` (perhaps a somewhat atypical usage example, but why not)
 - [ ] validation: I think `eval-config.nix` should make full use of the official interface as part of this PR. It is a bit hard to validate the extracted code without seeing that the legacy entrypoint can use it properly.
