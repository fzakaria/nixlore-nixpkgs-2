From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uqm: fix build
Date: Mon, 14 Sep 2020 20:08:38 +0000
Message-ID: <97919.rc488190785@nixpkgs.nixlore.dev>
In-Reply-To: <97919.patch.bfb5c2819f5d@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev> <97919.patch.bfb5c2819f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919#discussion_r488190785
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uqm/default.nix b/pkgs/games/uqm/default.nix
> @@ -65,6 +65,12 @@ in stdenv.mkDerivation rec {
>      ln -s "${videos}" "uqm-${version}/content/addons/3dovideo"
>    '';
>  
> +  patchFlags = [ "-p0" ];
> +  patches = [ ./tempfile.patch ];

```suggestion
  postPatch = "substituteInPlace build/unix/config_functions --replace "/tmp/build.$$.tmp" "$TMP/build.$$.tmp"
```
An inline one-line patch is preferable IMHO vs a separate patch file which might need removed in future.
