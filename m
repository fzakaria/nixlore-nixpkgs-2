From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libctemplate: 2.3 -> 2.4
Date: Wed, 23 Dec 2020 07:16:33 +0000
Message-ID: <107423.rc547742564@nixpkgs.nixlore.dev>
In-Reply-To: <107423.patch.b53d5697976f@nixpkgs.nixlore.dev>
References: <107423@nixpkgs.nixlore.dev> <107423.patch.b53d5697976f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107423#discussion_r547742564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libctemplate/default.nix b/pkgs/development/libraries/libctemplate/default.nix
> @@ -1,21 +1,26 @@
> [...]
> -  buildInputs = [ python2 ];
> +  nativeBuildInputs = [ python3 autoconf automake libtool ];
>  
>    postPatch = ''
>      patchShebangs .
>    '';
>  
> +  preConfigure = "./autogen.sh";

```suggestion
  preConfigure = ''
    ./autogen.sh
  '';
```
