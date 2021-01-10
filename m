From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 16:06:51 +0000
Message-ID: <92708.rc554587804@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc554585172@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc554585172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554587804
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,48 +1,39 @@
> [...]
> -  name = "freeimage-3.18.0";
> +  pname = "freeimage";
> +  version = "unstable-2020-07-04";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/freeimage/FreeImage3180.zip";
> -    sha256 = "1z9qwi9mlq69d5jipr3v2jika2g0kszqdzilggm99nls5xl7j4zl";
> +  src = fetchzip {

> Funnily enough this problem [already happened once](https://github.com/NixOS/nixpkgs/pull/92708#discussion_r550430348). I didn't know you could access the svn repository like that, thanks.

I hope using the svn:// would address that
