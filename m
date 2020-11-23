From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:06:43 +0000
Message-ID: <104662.rc528656373@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528656373
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -8,10 +8,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "audit-2.8.5"; # at the next release, remove the patches below!
> +  pname = "audit";
> +  version = "2.8.5"; # at the next release, remove the patches below!
>  
>    src = fetchurl {
> -    url = "https://people.redhat.com/sgrubb/audit/${name}.tar.gz";
> +    url = "https://people.redhat.com/sgrubb/audit/${pname}-${version}.tar.gz";

```suggestion
    url = "https://people.redhat.com/sgrubb/${pname}/${pname}-${version}.tar.gz";
```
