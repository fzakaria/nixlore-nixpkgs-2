From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 18:46:17 +0000
Message-ID: <112477.rc606369978@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606369978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -52,15 +54,151 @@ Erlang.mk functions similarly to Rebar3, except we use `buildErlangMk` instead o
> [...]
> +    MY_ENV_VAR="my_value";
> +  };
> +
> +  nodeDependencies =
> +    (pkgs.callPackage ./assets/default.nix { }).shell.nodeDependencies;
> +
> +  frontEndFiles = stdenvNoCC.mkDerivation {
> +    pname = "frontend-${name}";

```suggestion
    pname = "frontend-${pname}";
```

otherwise that would be rebuild when the version updates but the deps are the same.
