From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMavenArtifact: deprecate phases & use pname+version
Date: Sun, 19 Mar 2023 20:50:04 +0000
Message-ID: <219707.rc1141466497@nixpkgs.nixlore.dev>
In-Reply-To: <219707.patch.0f57b4bd736c@nixpkgs.nixlore.dev>
References: <219707@nixpkgs.nixlore.dev> <219707.patch.0f57b4bd736c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219707#discussion_r1141466497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
> @@ -37,13 +37,13 @@ assert (url == "") || (urls == []);
> [...]
>      lib.concatStrings [
> -      (lib.replaceStrings ["."] ["_"] groupId) "_"
> -      (lib.replaceStrings ["."] ["_"] artifactId) "-"
> -      version
> +      (lib.replaceStrings [ "." ] [ "_" ] groupId)
> +      "_"
> +      (lib.replaceStrings [ "." ] [ "_" ] artifactId)
>      ];

```suggestion
  pname = (lib.replaceStrings [ "." ] [ "_" ] groupId) + "_" + (lib.replaceStrings [ "." ] [ "_" ] artifactId);
```
Is this equal to this?
