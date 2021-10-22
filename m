From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 11:26:08 +0000
Message-ID: <141143.rc734456635@nixpkgs.nixlore.dev>
In-Reply-To: <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734456635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,95 @@
> [...]
>        };
> -    in
> -      stdenv.mkDerivation {
> -        pname = "hadoop";
> -        inherit version;
>  
> -        src = binary-distributon;
> +      nativeBuildInputs = [ makeWrapper ] ++ optional (nativeLibs != [] || libPatches != "") [ autoPatchelfHook ];

```suggestion
      nativeBuildInputs = [ makeWrapper ]
        ++ optional (nativeLibs != [] || libPatches != "") [ autoPatchelfHook ];

```
