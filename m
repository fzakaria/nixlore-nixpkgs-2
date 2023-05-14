From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truvari: disable some tests on darwin
Date: Sun, 14 May 2023 19:20:55 +0000
Message-ID: <231598.rc1193196553@nixpkgs.nixlore.dev>
In-Reply-To: <231598.patch.7edb72db10be@nixpkgs.nixlore.dev>
References: <231598@nixpkgs.nixlore.dev> <231598.patch.7edb72db10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231598#discussion_r1193196553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -24,6 +26,19 @@ in python3Packages.buildPythonApplication rec {
>      hash = "sha256-UJNMKEV5m2jFqnWvkVAtymkcE2TjPIXp7JqRZpMSqsE=";
>    };
>  
> +  patches = lib.optionals stdenv.isDarwin [

```suggestion
  patches = [
```
if those patches don't break linux, we apply them to all arches to prevent bit rotting
