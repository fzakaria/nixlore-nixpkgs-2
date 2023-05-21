From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.19.2 -> 0.20.0
Date: Sun, 21 May 2023 15:15:04 +0000
Message-ID: <231260.rc1199784194@nixpkgs.nixlore.dev>
In-Reply-To: <231260.patch.ada7f14219b6@nixpkgs.nixlore.dev>
References: <231260@nixpkgs.nixlore.dev> <231260.patch.ada7f14219b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231260#discussion_r1199784194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
> @@ -2,15 +2,15 @@
> [...]
> +  version = "0.20.0"; # When updating, also check if the repo version changed and adjust repoVersion below
>    rev = "v${version}";
>  
>    passthru.repoVersion = "13"; # Also update kubo-migrator when changing the repo version
>  
>    # Kubo makes changes to it's source tarball that don't match the git source.
>    src = fetchurl {
>      url = "https://github.com/ipfs/kubo/releases/download/${rev}/kubo-source.tar.gz";

```suggestion

  passthru.repoVersion = "13"; # Also update kubo-migrator when changing the repo version

  # Kubo makes changes to it's source tarball that don't match the git source.
  src = fetchurl {
    url = "https://github.com/ipfs/kubo/releases/download/v${version}/kubo-source.tar.gz";
```
