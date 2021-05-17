From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synergy: 1.11.1 -> 1.13.1.41
Date: Mon, 17 May 2021 19:16:04 +0000
Message-ID: <123359.rc633798959@nixpkgs.nixlore.dev>
In-Reply-To: <123359.rc633681606@nixpkgs.nixlore.dev>
References: <123359@nixpkgs.nixlore.dev> <123359.rc633681606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123359#discussion_r633798959
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -5,41 +5,21 @@
> [...]
> +  version = "1.13.1.41";
>  
>    src = fetchFromGitHub {
>      owner = "symless";
>      repo = "synergy-core";
>      rev = "${version}-stable";
> -    sha256 = "1jk60xw4h6s5crha89wk4y8rrf1f3bixgh5mzh3cq3xyrkba41gh";
> +    fetchSubmodules = true;

No, that won't work, since the build script checks for the submodule and fails if it doesn't exist. Also, it builds everything in the same target - the check just runs one of the binaries built along with everything else.
