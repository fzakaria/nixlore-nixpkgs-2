From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hddtemp: add support for HDD/SSD temperature montoring
Date: Sun, 31 Jan 2021 11:27:59 +0000
Message-ID: <111383.rc567411394@nixpkgs.nixlore.dev>
In-Reply-To: <111383.patch.848f860942be@nixpkgs.nixlore.dev>
References: <111383@nixpkgs.nixlore.dev> <111383.patch.848f860942be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111383#discussion_r567411394
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hddtemp/default.nix b/pkgs/tools/misc/hddtemp/default.nix
> @@ -1,13 +1,15 @@
> [...]
>  
> +in
> +stdenv.mkDerivation rec {
> +  pname = "hddtemp";
> +  version = "0.3_beta15";
> +
>    src = fetchurl {
>      url = "mirror://savannah/hddtemp/hddtemp-0.3-beta15.tar.bz2";

Minor thing: You could also tie this to `version`.

```suggestion
    url = "mirror://savannah/hddtemp/hddtemp-${builtins.replaceStrings [ "_" ] [ "-" ] version}.tar.bz2";
```
