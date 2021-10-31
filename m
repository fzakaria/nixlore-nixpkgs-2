From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sun, 31 Oct 2021 21:14:26 +0000
Message-ID: <143756.rc739877042@nixpkgs.nixlore.dev>
In-Reply-To: <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.patch.0f8c463466e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739877042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> +{ fetchFromGitHub, lib, stdenv }:
> +  stdenv.mkDerivation
> +    { pname = "z";
> +      version = "1622481819";
> +      # ^ there isn't a version, so the UNIX time of the commit is used

```suggestion
{ fetchFromGitHub, lib, stdenv }:

stdenv.mkDerivation {
  pname = "z";
  version = "unstable-XXXX-XX-XX";
```

please fill in the iso date. We don't use unix time for such things.
