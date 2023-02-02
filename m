From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_testing: remove unused options for 6.2
Date: Thu, 02 Feb 2023 22:10:35 +0000
Message-ID: <214272.rc1095140151@nixpkgs.nixlore.dev>
In-Reply-To: <214272.patch.ad5c8e467ce9@nixpkgs.nixlore.dev>
References: <214272@nixpkgs.nixlore.dev> <214272.patch.ad5c8e467ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214272#discussion_r1095140151
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -431,7 +431,7 @@ let
>        F2FS_FS_COMPRESSION = whenAtLeast "5.6" yes;
>        UDF_FS              = module;
>  
> -      NFSD_V2_ACL            = yes;
> +      NFSD_V2_ACL            = whenOlder "6.2" yes;

Just noting for the record (in case somebody comes searching) that this option still exists, but NFSD_V2 now needs to be manually enabled.  The description is:

> NFSv2 (RFC 1094) was the first publicly-released version of NFS.  Unless you are hosting ancient (1990's era) NFS clients, you don't need this.

So letting that go away with 6.2 sounds fine to me.
