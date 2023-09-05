From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: init at 504
Date: Tue, 05 Sep 2023 05:16:00 +0000
Message-ID: <225951.rc1315373903@nixpkgs.nixlore.dev>
In-Reply-To: <225951.patch.efc57086fb0a@nixpkgs.nixlore.dev>
References: <225951@nixpkgs.nixlore.dev> <225951.patch.efc57086fb0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225951#discussion_r1315373903
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tableplus/default.nix b/pkgs/applications/misc/tableplus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tableplus";
> +  version = "504";
> +  src = fetchurl {
> +    url = "https://download.tableplus.com/macos/${finalAttrs.version}/TablePlus.dmg";
> +    sha256 = "sha256-YFUquv71QFEnlmh93+HsFN6XtgoUx6CMOVqfdWAIWfo=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
