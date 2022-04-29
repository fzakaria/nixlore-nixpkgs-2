From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Fri, 29 Apr 2022 15:02:09 +0000
Message-ID: <136006.rc861891851@nixpkgs.nixlore.dev>
In-Reply-To: <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev> <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#discussion_r861891851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -12,24 +27,33 @@ stdenv.mkDerivation rec {
> [...]
> -    # Allow sessions to inherit the PATH from the parent dropbear.
> -    # Otherwise they only get the usual /bin:/usr/bin kind of PATH
> -    ./pass-path.patch
> -  ];
> -
> -  buildInputs = [ zlib ] ++ lib.optionals enableStatic [ glibc.static zlib.static ];
> +  postInstall = lib.optionalString enableSCP ''
> +    ln -s scp $out/bin/dbscp

```suggestion
    ln -rs $out/bin/scp $out/bin/dbscp
```
Do you mean this or to copy?
