From: "dzaima" <dzaima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Wed, 21 Dec 2022 09:39:28 +0000
Message-ID: <203989.rc1054178257@nixpkgs.nixlore.dev>
In-Reply-To: <203989.rc1037550874@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.rc1037550874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1054178257
X-GitHub-Login: dzaima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -16,6 +17,13 @@ let
>      rev = "3df8ae563a626ff7ae0683643092f0c3bc2481e5";
>      hash = "sha256:0rh9qp1bdm9aa77l0kn9n4jdy08gl6l7898lncskxiq9id6xvyb8";
>    };
> +  replxx-submodule = fetchFromGitHub {

fwiw, my replxx fork will likely deviate more and more from base replxx over time - it already handles case-insensitive partial autocompletion differently (quite important for BQN) among other things, and things I may do in the future include overhauling input parsing (allowing ctrl+backspace & ctrl+delete among other things, which'd require changing the behavior of the replxx include header), and making it use CBQNs UTF-8 routines instead of it rolling its own (which [have their issues](https://github.com/AmokHuginnsson/replxx/issues/12)), which'd make it inseparable from CBQN.
