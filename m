From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Sat, 18 Mar 2023 23:56:29 +0000
Message-ID: <221531.rc1141216223@nixpkgs.nixlore.dev>
In-Reply-To: <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.patch.8ac2f7bba2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1141216223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -1,44 +1,36 @@
> [...]
> +  singeli-submodule = callPackage ./singeli.nix { inherit lib fetchFromGitHub stdenvNoCC; };
>  in
>  assert genBytecode -> ((bqn-path != null) && (mbqn-source != null));
>  
>  stdenv.mkDerivation rec {
>    pname = "cbqn" + lib.optionalString (!genBytecode) "-standalone";
> -  version = "0.pre+date=2022-11-27";
> +  version = "0.pre+date=2023-02-01";

```suggestion
  version = "unstable-2023-02-01";
```
