From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.16 -> 4.4.27
Date: Mon, 06 Jul 2020 15:12:45 +0000
Message-ID: <92252.rc450291324@nixpkgs.nixlore.dev>
In-Reply-To: <92252.rc449908146@nixpkgs.nixlore.dev>
References: <92252@nixpkgs.nixlore.dev> <92252.rc449908146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92252#discussion_r450291324
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
> @@ -8,29 +8,24 @@
> [...]
> -  src = fetchFromGitHub {
> -    sha256 = "1q82fw63xzrnrgh1wyh457hal6vfdl6swqfq7l6kviywiwlzx7kd"; 
> -    rev = "v${version}";
> -    repo = "eid-mw";
> -    owner = "Fedict";
> +  src = fetchurl {
> +    url = "https://dist.eid.belgium.be/continuous/sources/eid-mw-${version}-v${version}.tar.gz";
> +    sha256 = "02dbwgnkzpxkc4avs7zcrrwbjn2v59g5ffpb6vcfi80ybimw9hm6";

> `dist.eid.belgium.be/` is the official release channel, where the releases are also signed. It seemed more appropriate to me.

I see, thanks! For now it would probably be be better to continue using GitHub as an upstream until something like #43233 lands. Someone might forget to GPG-verify the source tarball on version bumps. Until then GitHub gives better accountability (easy to get diffs). For 4.4.27 it doesn't matter anyway, because the git tag is signed by one of the developers.

> The 5.x releases seem to be unstable releases: they aren't mentioned on https://eid.belgium.be/en and in https://dist.eid.belgium.be/continuous/sources they have a commit hash in the released tarballs.

Ok, so then we should use 4.4.27.
