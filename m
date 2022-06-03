From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Fri, 03 Jun 2022 18:32:43 +0000
Message-ID: <175998.rc889230311@nixpkgs.nixlore.dev>
In-Reply-To: <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r889230311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
>    # only a Debian package release that is tagged in the upstream repo
>    version = "0.0.0+git20220520";
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

```suggestion
    # remove if cross-compiling gobject-introspection works
    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];
```
