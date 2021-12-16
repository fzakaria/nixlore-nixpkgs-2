From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Thu, 16 Dec 2021 12:21:59 +0000
Message-ID: <138386.rc770490346@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.756f45306b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r770490346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -74,24 +81,36 @@ let
> [...]
> +      unpacked = lib.trivial.pipe version [
> +        (lib.strings.splitString ".")
> +        (lib.lists.zipListsWith lib.attrsets.nameValuePair [ "a" "b" "c" "d" ])
> +        lib.attrsets.listToAttrs
> +      ];
> +      inherit (unpacked) a b c d;
> +    in
> +      "https://public.dhe.ibm.com/storage/tivoli-storage-management/maintenance/client/v${a}r${b}/Linux/LinuxX86_DEB/BA/v${a}${b}${c}/${version}-TIV-TSMBAC-LinuxX86_DEB.tar";

We can't use lib.versions.majorMinor etc here?
