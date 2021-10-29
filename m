From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:21:58 +0000
Message-ID: <142825.rc739228367@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.1c67b0deeff7@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.1c67b0deeff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739228367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
> @@ -342,6 +342,37 @@ $ dhall-to-nixpkgs directory ~/proj/dhall-semver
> [...]
> +    name = "proj";
> +    src = /Users/gabriel/proj/dhall-semver;
> +    file = "package.dhall";
> +    source = false;
> +    document = false;
> +    dependencies = [
> +      (buildDhallUrl {
> +        url = "https://prelude.dhall-lang.org/v17.0.0/package.dhall";

I think it would be a good example to use pname+version so that people don't start to hardcode name and versions in URL.
