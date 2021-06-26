From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 16:16:41 +0000
Message-ID: <127736.rc659186992@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.3b32d74601b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659186992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -4,18 +4,20 @@ for i in $initialPath; do
>      PATH=$PATH${PATH:+:}$i/bin
>  done
>  
> -mkdir $out
> +mkdir "$out"

we don't need to quote every $out because it cannot contain spaces.
