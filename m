From: "AlekSi" <AlekSi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Mon, 16 Jan 2023 10:58:01 +0000
Message-ID: <202559.rc1071103960@nixpkgs.nixlore.dev>
In-Reply-To: <202559.rc1060299180@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev> <202559.rc1060299180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#discussion_r1071103960
X-GitHub-Login: AlekSi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -15,7 +15,8 @@ buildGoModule rec {
>    };
>  
>    postPatch = ''
> -    echo ${version} > internal/util/version/gen/version.txt
> +    echo v${version} > build/version/version.txt
> +    echo nixpkgs     > build/version/branch.txt

I updated that PR to use a new file that will be used by some future FerretDB release; see FerretDB/FerretDB#1806.
