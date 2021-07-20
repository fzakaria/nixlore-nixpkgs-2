From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: 120.4.1 -> 121.0.0
Date: Tue, 20 Jul 2021 08:41:10 +0000
Message-ID: <130587.rc672925917@nixpkgs.nixlore.dev>
In-Reply-To: <130587.patch.504c9335f695@nixpkgs.nixlore.dev>
References: <130587@nixpkgs.nixlore.dev> <130587.patch.504c9335f695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130587#discussion_r672925917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/simutrans/default.nix b/pkgs/games/simutrans/default.nix
> @@ -11,28 +11,28 @@ let
> [...]
> -  ver3 = "1";
> -  version =   "${ver1}.${ver2}.${ver3}";
> -  ver_dash =  "${ver1}-${ver2}-${ver3}";
> +  ver1 = "121";
> +  ver2 = "0";
> +  ver3 = "";
> +  version  = "${ver1}.${ver2}" + (if ver3 == "" then "" else ".${ver3}");
> +  ver_dash = "${ver1}-${ver2}" + (if ver3 == "" then "" else "-${ver3}");

```suggestion
  ver_dash = "${ver1}-${ver2}${lib.optionalString (ver3 != "") "-${ver3}"}";
```
