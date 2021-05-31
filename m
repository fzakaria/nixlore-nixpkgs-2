From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Mon, 31 May 2021 11:53:27 +0000
Message-ID: <125066.rc642431700@nixpkgs.nixlore.dev>
In-Reply-To: <125066.patch.16ce96934052@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev> <125066.patch.16ce96934052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#discussion_r642431700
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -37,6 +38,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0n3k190qjhdlj10fjqijx6ismz0g7fk28i83j0480cxdqgmmlbxc";
>    };
>  
> +  patches = [
> +    # fix for CVE-2021-32613
> +    (fetchpatch {

Could you actually give the patch a `name = ` of something like `CVE-2021-32613.patch`? This can be detected by some automated vuln checker tools.
