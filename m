From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Sat, 29 Jul 2023 08:31:49 +0000
Message-ID: <243867.rc1278268711@nixpkgs.nixlore.dev>
In-Reply-To: <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278268711
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -1,43 +1,31 @@
> [...]
> -
> +  inherit version;
>    src = fetchFromGitHub {
>      owner = "owncast";
>      repo = "owncast";
>      rev = "v${version}";
> -    sha256 = "sha256-hbZtdJbCB+67KXtApSRAO7Srye+UO0FbilKftQH6ESE=";
> +    sha256 = "sha256-nBTuvVVnFlC75p8bRCN+lNl9fExBZrsLEesvXWwNlAQ=";

This is optional since it could be automatized treewide at some point.

The idea is to avoid using `sha256` as attribute and use `hash` everywhere.

Since there could be different hashing algorithms in use, this make sense.
