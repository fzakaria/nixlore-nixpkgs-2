From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: add pythonPackages type
Date: Sun, 31 Jan 2021 22:28:49 +0000
Message-ID: <110682.c770462506@nixpkgs.nixlore.dev>
In-Reply-To: <110682@nixpkgs.nixlore.dev>
References: <110682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110682#issuecomment-770462506
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR specifies the wrong type and causes the module to fail to evaluate with the following error:
```
A definition for option `services.buildbot-master.pythonPackages' is not of type `list of packages'. Definition values:
- In `/nix/store/8k9sjppjhszmgxv3abgj1mc4h0dz65v6-source/nixos/modules/services/continuous-integration/buildbot/master.nix': <function>
```
`services.buildbot-master.pythonPackages` is a function that returns a list of packages, not a list of packages.
