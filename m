From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sat, 27 Mar 2021 00:32:01 +0000
Message-ID: <116826.rc602642639@nixpkgs.nixlore.dev>
In-Reply-To: <116826@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602642639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -18,7 +21,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib;
> +  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib

```suggestion
  buildInputs = [ perl ] ++ lib.optionals !stdenv.isDarwin [ alsaLib ]
```
