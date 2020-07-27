From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmavenartifact: switch maven repository to https
Date: Mon, 27 Jul 2020 13:45:22 +0000
Message-ID: <93966.rc460900413@nixpkgs.nixlore.dev>
In-Reply-To: <93966.patch.b632706fa0e2@nixpkgs.nixlore.dev>
References: <93966@nixpkgs.nixlore.dev> <93966.patch.b632706fa0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93966#discussion_r460900413
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
> @@ -3,9 +3,8 @@
>  { fetchurl, stdenv }:
>  let
>    defaultRepos = [
> -    "http://repo1.maven.org/maven2"
> +    "https://repo1.maven.org/maven2"
>      "http://oss.sonatype.org/content/repositories/releases"
> -    "http://oss.sonatype.org/content/repositories/public"

it's not accessible for listing on that level, but works with explicit paths, e.g.:
https://oss.sonatype.org/content/repositories/public/io/github/opencubicchunks/cubicchunks/1.12.2-0.0-SNAPSHOT/ or https://oss.sonatype.org/content/repositories/public/org/codehaus/gant/gant_groovy2.3/1.9.12-SNAPSHOT/
so please revert it back, unless it causes issues (if so, please elaborate more)
