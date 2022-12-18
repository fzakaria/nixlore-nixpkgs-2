From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sun, 18 Dec 2022 11:07:02 +0000
Message-ID: <197613.rc1051578293@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1051573779@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1051573779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1051578293
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -14,18 +24,58 @@ buildGoModule rec {
> [...]
> -  doCheck = false;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/site/yarn.lock";
> +    hash = "sha256-xWHLllnJOivjxS56Hp9QhV7oNQhW6TROrzIN1B77eKE=";
> +  };
> +in
> +buildGoModule rec {
> +  inherit pname version src;

> https://nixos.org/manual/nix/stable/language/constructs.html#recursive-sets

yeah, they are really cool; and it has been my pleasure!

EDIT: it is just `rec { /*...*/ }` attrsets, not normal ones
