From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rrsync: change perl script to python script
Date: Mon, 11 Jul 2022 17:49:11 +0000
Message-ID: <181139.rc918202554@nixpkgs.nixlore.dev>
In-Reply-To: <181139.patch.c19c7d96c52c@nixpkgs.nixlore.dev>
References: <181139@nixpkgs.nixlore.dev> <181139.patch.c19c7d96c52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181139#discussion_r918202554
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ lib, stdenv, fetchurl, python, rsync, fetchpatch }:
>  
>  stdenv.mkDerivation {
>    pname = "rrsync";
>    inherit (rsync) version srcs;
>  
> -  buildInputs = [ rsync perl ];
> +  buildInputs = [ rsync python ];

```suggestion  
  buildInputs = [
    rsync
    (python3.withPackages (pythonPackages: with pythonPackages; [ braceexpand ]))
  ];
```

 1. As stated in the release notes in the issue, it requires python3. python defaults to the EOL python2, resulting in this change not solving anything.
 2. This change also incorporates the recommended dependency on `braceexpand`.
