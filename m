From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Wed, 05 May 2021 16:49:03 +0000
Message-ID: <121633.rc626735025@nixpkgs.nixlore.dev>
In-Reply-To: <121633.rc625426595@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev> <121633.rc625426595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#discussion_r626735025
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, python3, fetchFromGitHub, awscli }:
> +python3.pkgs.buildPythonApplication rec {

> black is packaged outside of `python-modules`. Its a pythonApplication, which gets treated differently

Yea, this is wrong, it's in `python-modules`, just also exported with `toPythonApplication`.

More succinctly, if people are expected to do `import nimbo`, then it should be in `python-modules`. However, if people are only expected it as a cli application (e.g.  `nimbo ...`). Then it should probably be packaged outside of `python-modules`. Going the application route gives you more freedom in deviating (can pin packages to other versions) from what is in `python-modules`.
