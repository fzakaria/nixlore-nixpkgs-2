From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Tue, 22 Dec 2020 18:17:54 +0000
Message-ID: <107126.rc547430060@nixpkgs.nixlore.dev>
In-Reply-To: <107126.rc545516229@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.rc545516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r547430060
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +28,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-ndb"
>      "--localstatedir=/var"
>      "--sharedstatedir=/com"
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}

Hmmm... I got them to work with dnf/libdnf previously, but I switched things over to microdnf (https://github.com/NixOS/nixpkgs/pull/107348)

I am trying to figure out how to test this.

The current derivation in master fails the same way as this PR, which might mean I'm doing the testing wrong:

Master:
```
>>> import sys; sys.path.insert(0, "/nix/store/d6xiz1csn529pqbmrxbvs3c7g2sv06xb-rpm-4.15.1/lib/python3.8/site-packages"); import rpm
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/d6xiz1csn529pqbmrxbvs3c7g2sv06xb-rpm-4.15.1/lib/python3.8/site-packages/rpm/__init__.py", line 38, in <module>
    from rpm._rpm import *
ImportError: dlopen(/nix/store/d6xiz1csn529pqbmrxbvs3c7g2sv06xb-rpm-4.15.1/lib/python3.8/site-packages/rpm/_rpm.so, 2): Symbol not found: _lua_strlen
  Referenced from: /nix/store/d6xiz1csn529pqbmrxbvs3c7g2sv06xb-rpm-4.15.1/lib/librpmio.9.dylib
  Expected in: flat namespace
 in /nix/store/d6xiz1csn529pqbmrxbvs3c7g2sv06xb-rpm-4.15.1/lib/librpmio.9.dylib
```
This PR:
```
>>> import sys; sys.path.insert(0, "/nix/store/2ws7pc2n2578qxjx5802v43kfnvsf0k1-rpm-4.16.1.2/lib/python3.8/site-packages/"); import rpm
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/2ws7pc2n2578qxjx5802v43kfnvsf0k1-rpm-4.16.1.2/lib/python3.8/site-packages/rpm/__init__.py", line 38, in <module>
    from rpm._rpm import *
ImportError: dlopen(/nix/store/2ws7pc2n2578qxjx5802v43kfnvsf0k1-rpm-4.16.1.2/lib/python3.8/site-packages/rpm/_rpm.so, 2): Symbol not found: _lua_strlen
  Referenced from: /nix/store/2ws7pc2n2578qxjx5802v43kfnvsf0k1-rpm-4.16.1.2/lib/librpmio.9.dylib
  Expected in: flat namespace
 in /nix/store/2ws7pc2n2578qxjx5802v43kfnvsf0k1-rpm-4.16.1.2/lib/librpmio.9.dylib
 ```
