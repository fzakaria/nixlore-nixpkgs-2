From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Wed, 25 Jan 2023 11:57:38 +0000
Message-ID: <209304.rc1086548630@nixpkgs.nixlore.dev>
In-Reply-To: <209304.patch.9c8786082708@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.patch.9c8786082708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1086548630
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

use overrideAttrs to inherit all attributes, including `src` and `patches`

```nix
{
  fs-repo-common = pname: version: kubo-migrator-unwrapped.overrideAttrs (old: {
    inherit pname version;
    sourceRoot = "kubo-migrator-src/${pname}";
    vendorSha256 = null;
    doCheck = false;
    meta = old.meta // {
      mainProgram = pname;
      description = "Individual migration for the filesystem repository of Kubo clients";
    };
  });

```
