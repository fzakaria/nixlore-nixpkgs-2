From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 03 Apr 2021 00:17:43 +0000
Message-ID: <112477.rc606525841@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606369219@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606369219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606525841
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -52,15 +54,151 @@ Erlang.mk functions similarly to Rebar3, except we use `buildErlangMk` instead o
> [...]
> +```nix
> +with import <nixpkgs> { };
> +
> +let
> +  packages = beam.packagesWith beam.interpreters.erlang;
> +  src = builtins.fetchgit {
> +    url = "ssh://git@github.com/your_id/your_repo";
> +    rev = "replace_with_your_commit";

I used fetchgit because I suspect the majority of cases would be a private repo. My understanding is that the only way to fetch a private repo is with fetchgit and the ssh url.
Let me know if I'm wrong here.
