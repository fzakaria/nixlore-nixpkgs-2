From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: 2.4.3 -> 2.4.5
Date: Wed, 25 Nov 2020 09:29:32 +0000
Message-ID: <104857.rc530225480@nixpkgs.nixlore.dev>
In-Reply-To: <104857.patch.2ddb0c7400df@nixpkgs.nixlore.dev>
References: <104857@nixpkgs.nixlore.dev> <104857.patch.2ddb0c7400df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104857#discussion_r530225480
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/corosync/default.nix b/pkgs/servers/corosync/default.nix
> @@ -9,11 +9,13 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "corosync-2.4.3";
> +  pname = "corosync";
> +  version = "2.4.5";
> +  name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "http://build.clusterlabs.org/corosync/releases/${name}.tar.gz";

```suggestion
    url = "http://build.clusterlabs.org/corosync/releases/${pname}-${version}.tar.gz";
```
