From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:05:42 +0000
Message-ID: <165303.rc832774522@nixpkgs.nixlore.dev>
In-Reply-To: <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
References: <165303@nixpkgs.nixlore.dev> <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165303#discussion_r832774522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -6,7 +6,7 @@
>  
>  with lib;
>  stdenv.mkDerivation rec {
> -  name = "dogecoin" + (toString (optional (!withGui) "d")) + "-" + version;
> +  pname = "dogecoin" + (toString (optional (!withGui) "d"));

```suggestion
  pname = "dogecoin" + optionalString (!withGui) "d";
```
