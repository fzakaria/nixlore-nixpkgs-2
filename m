From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 27 Oct 2021 09:15:21 +0000
Message-ID: <137939.rc737269788@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc718096994@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc718096994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r737269788
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -119,7 +145,9 @@ in stdenv.mkDerivation rec {
>      runHook postInstallCheck
>    '';
>  
> -  prefixKey = "--prefix=";
> +  installTargets = if (versionAtLeast version "4.4") then "install-core" else "install";
> +
> +  prefixKey = if (versionAtLeast version "4.4") then "DESTDIR=" else "--prefix=";

it has the desired effect so I guess it should be fine? Would you like me to try to build with `PREFIX` instead? I think it would work but we'd have to also override the default `DESTDIR`

Btw. we can't use `--prefix` since [it is disallowed](https://github.com/mongodb/mongo/blob/58971da1ef93435a9f62bf4708a81713def6e88c/SConstruct#L681-L684)
