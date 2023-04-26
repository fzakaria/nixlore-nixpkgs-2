From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xen:_mark_EOL_=E2=89=A4_4.15,_add_known_CVEs_in?= =?utf-8?q?_nixpkgs?=
Date: Wed, 26 Apr 2023 11:42:13 +0000
Message-ID: <228308.rc1177754495@nixpkgs.nixlore.dev>
In-Reply-To: <228308.patch.e8d6be7a4b4f@nixpkgs.nixlore.dev>
References: <228308@nixpkgs.nixlore.dev> <228308.patch.e8d6be7a4b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228308#discussion_r1177754495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -246,8 +246,19 @@ stdenv.mkDerivation (rec {
> [...]
> +      "CVE-2022-42333"
> +      "CVE-2022-42334"
> +      # https://www.openwall.com/lists/oss-security/2023/03/21/3
> +      # Affects 4.15 - 4.17
> +      "CVE-2022-42331"
>      # https://xenbits.xen.org/docs/unstable/support-matrix.html
> -    knownVulnerabilities = lib.optionals (lib.versionOlder version "4.13") [
> +    ] ++ lib.optionals (lib.versionOlder version "4.16") [

I think we are talking about the package being unmaintained with known security problems. The version itself is not EOL.

Versions older than 4.15 should be marked EOL though.

https://xenbits.xen.org/docs/unstable/support-matrix.html
