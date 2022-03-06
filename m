From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minidlna: 1.3.0 -> 1.3.1
Date: Sun, 06 Mar 2022 11:26:47 +0000
Message-ID: <162992.rc820219562@nixpkgs.nixlore.dev>
In-Reply-To: <162992.rc820217258@nixpkgs.nixlore.dev>
References: <162992@nixpkgs.nixlore.dev> <162992.rc820217258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162992#discussion_r820219562
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/minidlna/default.nix b/pkgs/tools/networking/minidlna/default.nix
> @@ -1,20 +1,25 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/project/minidlna/minidlna/${version}/minidlna-${version}.tar.gz";
> -    sha256 = "0qrw5ny82p5ybccw4pp9jma8nwl28z927v0j2561m0289imv1na7";
> +  # tarball for 1.3.1 is missing
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/${pname}/git";
> +    rev = "v${builtins.replaceStrings [ "."] [ "_" ] version}";
> +    hash = "sha256-nbvz/QHSZBTZEqX/utOoOF5vorhrxGqIBA9qfpIZzyU=";

Actually, apparently Sourceforge snapshots are short-lived, so probably best not to use snapshot URLs without a dedicated fetcher that ensures they're regenerated before downloading.
