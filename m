From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Make dolphin/dolphin-plugins, more, optional
Date: Wed, 02 Aug 2023 08:27:49 +0000
Message-ID: <218994.rc1281572982@nixpkgs.nixlore.dev>
In-Reply-To: <218994.patch.140fc770fd42@nixpkgs.nixlore.dev>
References: <218994@nixpkgs.nixlore.dev> <218994.patch.140fc770fd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218994#discussion_r1281572982
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/gopls/default.nix b/pkgs/development/tools/language-servers/gopls/default.nix
> @@ -2,17 +2,17 @@
> [...]
> +  version = "0.13.1";
>  
>    src = fetchFromGitHub {
>      owner = "golang";
>      repo = "tools";
>      rev = "gopls/v${version}";
> -    sha256 = "sha256-E/QX3J/ux7GAG93b1K7OdDjYBAzte2HMa6bfALtXgcU=";
> +    sha256 = "sha256-2eGnctA5HlNRGv9iV5HoT4ByA8fK/mTxldHll0UMD5c=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
