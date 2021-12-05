From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSourcehut: allow recursive fetching
Date: Sun, 05 Dec 2021 04:17:44 +0000
Message-ID: <148606.rc762508070@nixpkgs.nixlore.dev>
In-Reply-To: <148606.rc762443672@nixpkgs.nixlore.dev>
References: <148606@nixpkgs.nixlore.dev> <148606.rc762443672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148606#discussion_r762508070
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
> @@ -14,12 +15,36 @@ assert (lib.assertOneOf "vc" vc [ "hg" "git" ]);
> [...]
> +      fetch = fetchgit;
> +      arguments = vcArgs // { fetchSubmodules = true; };
> +    };
> +    "hg" = {
> +      fetch = fetchhg;
> +      arguments = vcArgs // { fetchSubrepos = true; };
> +    };
> +    "zip" = {

Thanks, I amended this.
