From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Thu, 05 Aug 2021 14:23:22 +0000
Message-ID: <122240.rc683502136@nixpkgs.nixlore.dev>
In-Reply-To: <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev> <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#discussion_r683502136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/goku.deps.nix b/pkgs/os-specific/darwin/goku/goku.deps.nix
> @@ -0,0 +1,1252 @@
> [...]
> +
> +let repos = [
> +        "https://repo1.maven.org/maven2/"
> +        "https://repo.clojars.org/" ];
> +  in rec {
> +      fetchmaven = pkgs.fetchMavenArtifact;
> +      makePaths = {extraClasspaths ? null}:
> +        (pkgs.lib.concatMap

```suggestion
{ lib, fetchMavenArtifact }:

let repos = [
        "https://repo1.maven.org/maven2/"
        "https://repo.clojars.org/" ];
  in rec {
      fetchmaven = fetchMavenArtifact;
      makePaths = {extraClasspaths ? null}:
        (lib.concatMap
```
