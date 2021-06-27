From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sun, 27 Jun 2021 02:04:05 +0000
Message-ID: <127736.rc659249167@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659186992@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659186992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659249167
X-GitHub-Login: happysalada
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

Agreed, however IMO it's better to try to quote in every case you can, you don't lose anything by doing it.
I feel this is more like a "style guide" than a real error.
Just like using [ over [[. Sometimes you can, but overall having a single style would make readability easier I think.
