From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:11:34 +0000
Message-ID: <142825.rc739946095@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739225750@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739225750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739946095
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
> @@ -342,6 +342,37 @@ $ dhall-to-nixpkgs directory ~/proj/dhall-semver
> [...]
> +    file = "package.dhall";
> +    source = false;
> +    document = false;
> +    dependencies = [
> +      (buildDhallUrl {
> +        url = "https://prelude.dhall-lang.org/v17.0.0/package.dhall";
> +        hash = "sha256-ENs8kZwl6QRoM9+Jeo/+JwHcOQ+giT2VjDQwUkvlpD4=";
> +        dhall-hash = "sha256:10db3c919c25e9046833df897a8ffe2701dc390fa0893d958c3430524be5a43e";

This is actually not a Nix hash.  It is a Dhall integrity check.

In my opinion, as far as Nix is concerned, this field should be treated as a binary blob.

As for whether or not to rename `dhall-hash` to `dhallHash`, I don't feel strongly either way.  But if we rename it, an additional PR will have to be sent to dhall-haskell that updates the values introduced in https://github.com/dhall-lang/dhall-haskell/pull/2318.

I think @Gabriel439 should be the one to decide which sounds better.
