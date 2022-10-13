From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Thu, 13 Oct 2022 21:36:52 +0000
Message-ID: <195511.r1141501949@nixpkgs.nixlore.dev>
In-Reply-To: <195511@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#pullrequestreview-1141501949
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the idea.

It's a problem I've also encountered and solved independently for `nixos/tests/nixops/default.nix`, but that solution required `virtualisation.additionalPaths`; so not immediately transferable to NixOS itself. I'm glad to see a more general and cleaner solution.
If I'm not mistaken, the nixops test could be supported the following instead of my hacky solution:

```
  deployer.system.extraDependencies = nodes.server.config.system.build.toplevel;
  server.system.includeBuildDependencies = true;
```

You might also be interested in what I've written down for a more efficient solution in https://github.com/NixOS/nixpkgs/issues/180529, but let's not work on that in this PR.
