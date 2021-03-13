From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sat, 13 Mar 2021 13:20:41 +0000
Message-ID: <116067.rc593750581@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc593438786@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc593438786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593750581
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = baseVersion + "+1-git-" + (builtins.substring 0 7 rev);
> +  name = baseName + "-" + version;
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://git.code.sf.net/p/${name}/code";

This won't work - the repo is based on the name of the project (empty), and there's no version in the path.
