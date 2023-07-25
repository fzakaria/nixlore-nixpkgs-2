From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Tue, 25 Jul 2023 20:52:23 +0000
Message-ID: <245440.rc1274108990@nixpkgs.nixlore.dev>
In-Reply-To: <245440.patch.f68995642f6e@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.patch.f68995642f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1274108990
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -10,11 +10,11 @@
>  
>  buildPythonPackage rec {
>    pname = "tomlkit";
> -  version = "0.11.6";
> +  version = "0.11.4";

Downgrading packages should be exceptional: Is the new behavior a bug or a feature?
- If it's a feature we should either
  - Introduce a new `tomlkit_11_4` attribute and use that, or
  - Define the older version internally to the `pkgs.formats` code (this way we don't have a new attribute to maintain)  
- If it's a bug we should add a comment here saying that we're waiting for the bug to get fixed before upgrading.
