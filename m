From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: replace name with pname&version
Date: Wed, 23 Mar 2022 09:55:36 +0000
Message-ID: <165271.rc833065549@nixpkgs.nixlore.dev>
In-Reply-To: <165271.rc832767156@nixpkgs.nixlore.dev>
References: <165271@nixpkgs.nixlore.dev> <165271.rc832767156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165271#discussion_r833065549
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
> @@ -19,7 +19,8 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "dns-root-data-2019-01-11";
> +  pname = "dns-root-data";
> +  version = "unstable-2019-01-11";

There are two independent pieces of data in there &ndash; IPs with names and DNSSEC root.  The DS set changed later: https://github.com/NixOS/nixpkgs/commit/c4a5565e7a77b1b6f217c2981099429942eab1a4
