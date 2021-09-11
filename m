From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Sat, 11 Sep 2021 19:41:25 +0000
Message-ID: <136924.rc706661553@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.133c3767b460@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.133c3767b460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r706661553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  propagatedBuildInputs = [ twisted pyopenssl service-identity ];
> +
> +  buildInputs = [ ];
> +
> +  patches = [ ./libgnutls-path.patch ];
> +  postPatch = ''
> +    sed -i 's|@gnutlslib@|'"${gnutls.out}/lib"'|g' gnutls/library/__init__.py

```suggestion
    sed -i 's|@gnutlslib@|'"${lib.getLib gnutls}/lib"'|g' gnutls/library/__init__.py
```
