From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydevd: fix darwin
Date: Tue, 11 Jul 2023 14:57:03 +0000
Message-ID: <242240.rc1259867949@nixpkgs.nixlore.dev>
In-Reply-To: <242240.rc1259817113@nixpkgs.nixlore.dev>
References: <242240@nixpkgs.nixlore.dev> <242240.rc1259817113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242240#discussion_r1259867949
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
> @@ -48,6 +49,9 @@ buildPythonPackage rec {
>      # AssertionError pydevd_tracing.set_trace_to_threads(tracing_func) == 0
>      "test_tracing_other_threads"
>      "test_tracing_basic"
> +  ] ++ lib.optionals stdenv.isDarwin [

if you let me know what would be a good summary in your opinion, I'm happy to add a comment
