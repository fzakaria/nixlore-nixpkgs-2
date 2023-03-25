From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.25.1 -> 1.25.3
Date: Sat, 25 Mar 2023 15:58:06 +0000
Message-ID: <223069.rc1148394718@nixpkgs.nixlore.dev>
In-Reply-To: <223069.patch.b2258ed67c3c@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev> <223069.patch.b2258ed67c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069#discussion_r1148394718
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -18,30 +19,23 @@
> [...]
> +  version = "1.25.3";
>    bazel = bazel_5;
>    src = fetchFromGitHub {
>      owner = "envoyproxy";
>      repo = "envoy";
> -    inherit (srcVer) rev;
> +    rev = "v${version}";
>      sha256 = "sha256-qA3+bta2vXGtAYX3mg+CmSIEitk4576JQB/QLPsj9Vc=";

It seems unlikely that the sha256 of the src repo would not have changed between v1.25.1 and v1.25.3.
