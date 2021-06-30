From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 00:55:06 +0000
Message-ID: <127736.rc661056503@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659186992@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659186992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661056503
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

Removing quotes from [[ removes extra characters which no ones needs and makes the code shorter by not using shortcuts no one truly can remember. Adding " to every [[ just for the sake of it increases the diff for nothing. Just remove them to focus on whats important.
