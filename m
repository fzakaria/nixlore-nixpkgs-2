From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:06:05 +0000
Message-ID: <165303.rc832774624@nixpkgs.nixlore.dev>
In-Reply-To: <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
References: <165303@nixpkgs.nixlore.dev> <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165303#discussion_r832774624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/namecoin/default.nix b/pkgs/applications/blockchains/namecoin/default.nix
> @@ -4,7 +4,7 @@
>  with lib;
>  stdenv.mkDerivation rec {
>    version = "nc22.0";
> -  name = "namecoin" + toString (optional (!withGui) "d") + "-" + version;
> +  pname = "namecoin" + toString (optional (!withGui) "d");

```suggestion
  pname = "namecoin" + optionalString (!withGui) "d";
```
