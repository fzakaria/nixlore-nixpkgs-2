From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:12:21 +0000
Message-ID: <104662.rc528659299@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528659299
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ioport/default.nix b/pkgs/os-specific/linux/ioport/default.nix
> @@ -1,12 +1,16 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "ioport-1.2";
> +  pname = "ioport";
> +  version = "1.2";
> +
>    src = fetchurl {
>      url = "https://people.redhat.com/rjones/ioport/files/ioport-1.2.tar.gz";

```suggestion
    url = "https://people.redhat.com/rjones/${pname}/files/${pname}-${version}.tar.gz";
```
