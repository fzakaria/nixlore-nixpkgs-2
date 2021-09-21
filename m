From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mergerfs: 2.32.4 -> 2.32.6
Date: Tue, 21 Sep 2021 22:10:41 +0000
Message-ID: <131636.rc713454701@nixpkgs.nixlore.dev>
In-Reply-To: <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev> <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636#discussion_r713454701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
> @@ -20,11 +20,17 @@ stdenv.mkDerivation rec {
> [...]
> +        rsync
> +        python3.pkgs.xattr
> +      ];
> +    in ''
> +      for program in $out/bin/mergerfs.*; do
> +        wrapProgram "$program" --prefix PATH : ${binPath}
> +      done
> +    '';

```suggestion
  postInstall =
    let
      binPath = ;
    in ''
      for program in $out/bin/mergerfs.*; do
        wrapProgram "$program" --prefix PATH : ${lib.makeBinPath [ rsync python3.pkgs.xattr ]}
      done
    '';
```
