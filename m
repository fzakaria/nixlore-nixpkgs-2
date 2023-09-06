From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 13:34:45 +0000
Message-ID: <253579.rc1317295999@nixpkgs.nixlore.dev>
In-Reply-To: <253579.r1613358469@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.r1613358469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317295999
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +# Testing this requires a Thinkpad or the presense of /proc/acpi/ibm/fan
> +stdenv.mkDerivation rec {

Use the `finalAttrs` pattern instead of rec: https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
