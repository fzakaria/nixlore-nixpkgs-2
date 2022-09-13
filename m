From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix mangled pname/meta integrations
Date: Tue, 13 Sep 2022 09:42:22 +0000
Message-ID: <191003.rc969395881@nixpkgs.nixlore.dev>
In-Reply-To: <191003.patch.9f6310d611bc@nixpkgs.nixlore.dev>
References: <191003@nixpkgs.nixlore.dev> <191003.patch.9f6310d611bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191003#discussion_r969395881
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -179,7 +179,7 @@ rec {
>      lib.extendDerivation true passthru (stdenv.mkDerivation {
>        src = unresholved;
>        version = unresholved.version;
> -      pname = "resholved-${unresholved.pname}";
> +      name = "resholved-${unresholved.name}";

The `pname`/`version` fix will probably take a while because the issue is in Nix: the JSON nix generates (and is consumed in repology) doesn't include the `pname`/`version` attributes, only the `name` one (and in the cases where `pname`/`version` is set but `name` is not, we actually concat both).

See https://github.com/NixOS/nix/pull/4463.

So I suggest that if you want to fix package names in repology in the short term, just leave the pname untouched, this is how most builders should work anyway.
