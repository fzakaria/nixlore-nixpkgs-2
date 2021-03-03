From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Wed, 03 Mar 2021 12:52:54 +0000
Message-ID: <114974.rc586391369@nixpkgs.nixlore.dev>
In-Reply-To: <114974.patch.dd267971e1b6@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev> <114974.patch.dd267971e1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#discussion_r586391369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchurl, perl, libunwind, buildPackages }:
>  
> +assert stdenv.isLinux;

Can we add a comment explaining the situation?
