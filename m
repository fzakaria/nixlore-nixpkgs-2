From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Fri, 27 Aug 2021 10:08:35 +0000
Message-ID: <133786.c907088432@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-907088432
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://nixos.org/manual/nixos/stable/#sec-ad-hoc-packages

> The -A flag specifies the package by its attribute name; without it, the package is installed by matching against its package name (e.g. thunderbird).

`jdk8` is not the package name, while `openjdk` is, which makes `nix-env -i openjdk` work.

In general, you are better off specifying `nix-env -iA nixos.jdk8` to be sure that you install what you want
