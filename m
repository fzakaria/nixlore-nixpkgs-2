From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: fix build on darwin
Date: Fri, 19 Nov 2021 23:48:56 +0000
Message-ID: <146664.rc753595816@nixpkgs.nixlore.dev>
In-Reply-To: <146664.rc753588362@nixpkgs.nixlore.dev>
References: <146664@nixpkgs.nixlore.dev> <146664.rc753588362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146664#discussion_r753595816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-mnGC/moQANloR5ODwRjzJzBa55OEZ9QU+9WpAHxQE/g=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

even better would be to upstream the fix, then fetch the patch.
