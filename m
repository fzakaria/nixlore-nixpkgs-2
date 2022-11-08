From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratoolkit: init at 2.11.3
Date: Tue, 08 Nov 2022 10:46:26 +0000
Message-ID: <197575.rc1016454004@nixpkgs.nixlore.dev>
In-Reply-To: <197575.patch.81d6f1c7dc78@nixpkgs.nixlore.dev>
References: <197575@nixpkgs.nixlore.dev> <197575.patch.81d6f1c7dc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197575#discussion_r1016454004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sratoolkit/default.nix b/pkgs/applications/science/biology/sratoolkit/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    bzip2
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  sourceRoot = "./sratoolkit.${version}-ubuntu64/bin";
> +
> +  installPhase = ''
> +    for i in $(ls -p | grep -v / | grep -v remote-fuser ) ;  do

```suggestion
    for i in $(ls -p | grep -v / | grep -v remote-fuser);  do
```
Please do not rely on ls. How many files do we need to copy? Maybe just do it manually.
