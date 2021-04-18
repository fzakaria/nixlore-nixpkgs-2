From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 23:18:58 +0000
Message-ID: <119731.rc615471498@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615467606@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615467606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615471498
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,29 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +#### Regular tests
> +
> +Tests that are part of the source package are commonly executed in the `installCheckPhase`. For tests that are introduced in nixpkgs, adding them to `passthru.tests` is preferable because `installCheckPhase` introduces overhead for every build, where `passthru.tests` can be executed independently of the build.
> +
> +```nix
> +{ /* ... */ }:
> +let
> +  key = mkDerivation {

I guess this question is too focused on the trees; my forest-thought was whether anything in the example might mislead new packagers.
