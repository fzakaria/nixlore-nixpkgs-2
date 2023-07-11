From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydevd: fix darwin
Date: Tue, 11 Jul 2023 14:23:11 +0000
Message-ID: <242240.rc1259817113@nixpkgs.nixlore.dev>
In-Reply-To: <242240.patch.cfc32c250ae2@nixpkgs.nixlore.dev>
References: <242240@nixpkgs.nixlore.dev> <242240.patch.cfc32c250ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242240#discussion_r1259817113
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
> @@ -48,6 +49,9 @@ buildPythonPackage rec {
>      # AssertionError pydevd_tracing.set_trace_to_threads(tracing_func) == 0
>      "test_tracing_other_threads"
>      "test_tracing_basic"
> +  ] ++ lib.optionals stdenv.isDarwin [

Thank you for testing on darwin and sorry for my late reply. When it's possible you can add a comment on why it is failing or maybe link to an upstream issue
