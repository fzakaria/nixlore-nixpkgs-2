From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:57:52 +0000
Message-ID: <104662.rc528651586@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528651586
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackmeter/default.nix b/pkgs/applications/audio/jackmeter/default.nix
> @@ -1,17 +1,18 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "jackmeter-0.4";
> +  pname = "jackmeter";
> +  version = "0.4";
>  
>    src = fetchurl {
> -    url = "https://www.aelius.com/njh/jackmeter/${name}.tar.gz";
> +    url = "https://www.aelius.com/njh/jackmeter/${pname}-${version}.tar.gz";

```suggestion
    url = "https://www.aelius.com/njh/${pname}/${pname}-${version}.tar.gz";
```
