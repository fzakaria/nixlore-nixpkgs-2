From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: init at unstable-2022-11-10
Date: Thu, 17 Nov 2022 12:29:32 +0000
Message-ID: <201613.rc1025128277@nixpkgs.nixlore.dev>
In-Reply-To: <201613.rc1025066251@nixpkgs.nixlore.dev>
References: <201613@nixpkgs.nixlore.dev> <201613.rc1025066251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201613#discussion_r1025128277
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asmjit/default.nix b/pkgs/development/libraries/asmjit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, lib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "asmjit";
> +  version = "0c03ed2";

I couldn't find any Nix specific guidance for such packages, so I looked at what Debian and Arch Linux do:
Debian: "0.0~git20201108.4b13f71-1"
Arch: "r417.5c469e3"

I think a good compromise is this scheme: `${date}-${abbreviatedCommit}`.
