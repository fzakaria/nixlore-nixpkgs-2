From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: build from source and enable python bindings
Date: Thu, 22 Apr 2021 19:22:04 +0000
Message-ID: <119997.rc618677709@nixpkgs.nixlore.dev>
In-Reply-To: <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
References: <119997@nixpkgs.nixlore.dev> <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119997#discussion_r618677709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -1,8 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lief-project";
> +    repo = "LIEF";
> +    rev = version;
> +    sha256 = "DgsTrJ2+zdXJK6CdDOan7roakaaxQiwrVeiQnzJnk0A=";
> +  };
> +
> +  outputs = [ "out" "py" ];

```
lief: Ask if output path include (2.6M) could be split with outputs = [ ... "dev" ];
lief: Ask if output path lib (46.9M) could be split with outputs = [ ... "lib" ];
```

```suggestion
  outputs = [ "out" "py" "dev" ];
```

Maybe we could also add lib or delete the static file.

```
$ tree -l results/lief/lib/
dr-xr-xr-x root root 47 MB Thu Jan  1 01:00:01 1970  lib
├── .r--r--r-- root root  47 MB Thu Jan  1 01:00:01 1970  libLIEF.a
└── dr-xr-xr-x root root 4.3 KB Thu Jan  1 01:00:01 1970  pkgconfig
   └── .r--r--r-- root root 347 B Thu Jan  1 01:00:01 1970  LIEF.pc
```
