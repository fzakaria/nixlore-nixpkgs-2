From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: obtain commit hash through `git rev-parse HEAD`
Date: Tue, 28 Mar 2023 22:31:50 +0000
Message-ID: <223648.rc1151213886@nixpkgs.nixlore.dev>
In-Reply-To: <223648.patch.81220956c198@nixpkgs.nixlore.dev>
References: <223648@nixpkgs.nixlore.dev> <223648.patch.81220956c198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223648#discussion_r1151213886
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -18,30 +19,23 @@
> [...]
> +  version = "1.25.1";
>    bazel = bazel_5;
>    src = fetchFromGitHub {
>      owner = "envoyproxy";
>      repo = "envoy";
> -    inherit (srcVer) rev;
> +    rev = "v${version}";
>      sha256 = "sha256-qA3+bta2vXGtAYX3mg+CmSIEitk4576JQB/QLPsj9Vc=";

ℹ️ This hash is still the same after this change
