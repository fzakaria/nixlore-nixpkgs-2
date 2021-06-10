From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 08:05:34 +0000
Message-ID: <125350.rc648948653@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc648918384@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc648918384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r648948653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -57,23 +64,28 @@ stdenv.mkDerivation rec {
>    src = srcFolder;
>  
>    dontBuild = true;
> +  #phases = [unpackPhase installPhase installCheckPhase];
> +  unpackPhase = ''

You can use the default `unpackPhase`. No need to override it.
`installPhase` will have these files in the working directory

```
drwxr-xr-x 4 nixbld nixbld  4096 Jan  1  2000 .
drwxr-xr-x 3 nixbld nixbld  4096 Jan  1  2000 ..
-rwxr-xr-x 1 nixbld nixbld 34520 Jan  1  2000 LICENSE
drwxr-xr-x 4 nixbld nixbld  4096 Jan  1  2000 console
drwxr-xr-x 5 nixbld nixbld  4096 Jun 10 08:03 server
-rwxr-xr-x 1 nixbld nixbld  4618 Jan  1  2000 typedb
```
