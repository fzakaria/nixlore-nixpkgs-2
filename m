From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.protobuf: fix build
Date: Sun, 09 Jul 2023 21:25:49 +0000
Message-ID: <241000.rc1257544251@nixpkgs.nixlore.dev>
In-Reply-To: <241000.patch.8ec5e67f632a@nixpkgs.nixlore.dev>
References: <241000@nixpkgs.nixlore.dev> <241000.patch.8ec5e67f632a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241000#discussion_r1257544251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -41,6 +41,8 @@ buildPythonPackage {
>      fi
>    '';
>  
> +  nativeBuildInputs = lib.optional isPyPy [ tzdata ];

```suggestion
  nativeBuildInputs = lib.optional isPyPy tzdata;
```
