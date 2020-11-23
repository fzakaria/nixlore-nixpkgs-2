From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:11:04 +0000
Message-ID: <104662.rc528658608@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528658608
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hd-idle/default.nix b/pkgs/os-specific/linux/hd-idle/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "hd-idle-1.05";
> +  pname = "hd-idle";
> +  version = "1.05";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/hd-idle/${name}.tgz";
> +    url = "mirror://sourceforge/project/hd-idle/${pname}-${version}.tgz";

```suggestion
    url = "mirror://sourceforge/project/${pname}/${pname}-${version}.tgz";
```
