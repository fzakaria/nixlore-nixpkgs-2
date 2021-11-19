From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: fix build on darwin
Date: Fri, 19 Nov 2021 23:55:25 +0000
Message-ID: <146664.rc753597349@nixpkgs.nixlore.dev>
In-Reply-To: <146664.rc753588362@nixpkgs.nixlore.dev>
References: <146664@nixpkgs.nixlore.dev> <146664.rc753588362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146664#discussion_r753597349
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-mnGC/moQANloR5ODwRjzJzBa55OEZ9QU+9WpAHxQE/g=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

> that shouldn't harm linux, right?

I prefer the way it is. In case this package is updated and this line changes, this will only affect Darwin and not Linux.
