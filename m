From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libnacl: 1.7.1 -> 1.7.2
Date: Mon, 15 Feb 2021 07:27:35 +0000
Message-ID: <113050.rc575985743@nixpkgs.nixlore.dev>
In-Reply-To: <113050.rc575876883@nixpkgs.nixlore.dev>
References: <113050@nixpkgs.nixlore.dev> <113050.rc575876883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113050#discussion_r575985743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnacl/default.nix b/pkgs/development/python-modules/libnacl/default.nix
> @@ -1,33 +1,41 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "10rpim9lf0qd861a3miq8iqg8w87slqwqni7nq66h72jdk130axg";
> +    sha256 = "sha256-nttR9PQimhqd2pByJ5IJzJ4RmSI4y7lcX7a7jcK+vqc=";
>    };
>  
> -  checkInputs = [ pytest ];
>    propagatedBuildInputs = [ libsodium ];

Yes, it's not needed during runtime.

```bash
ew/pr-113050-2/results/python38Packages.libnacl/lib/python3.8/site-packages]$ python
Python 3.7.9 (default, Aug 15 2020, 06:36:35) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import libnacl.public
>>> fred = libnacl.public.SecretKey()
>>> raw_sk = fred.sk
>>> print(raw_sk)
b'\x8a>\xfa\xfe4\xa7M \x06}D\xea@\xa4\x02M1w \xda\xb0L\x8f\x8dR\xc47\x01\x00\nxM'
```
