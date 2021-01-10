From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datefudge: work correctly even if GNU date is not in PATH
Date: Sun, 10 Jan 2021 19:44:14 +0000
Message-ID: <94045.rc554613457@nixpkgs.nixlore.dev>
In-Reply-To: <94045.patch.1f0378fee718@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev> <94045.patch.1f0378fee718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045#discussion_r554613457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/datefudge/default.nix b/pkgs/tools/system/datefudge/default.nix
> @@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
>      rev = "debian/${version}";
>      sha256 = "1nh433yx4y4djp0bs6aawqbwk7miq7fsbs9wpjlyh2k9dvil2lrm";
>    };
> +  nativeBuildInputs = lib.optional (coreutils != null) makeWrapper;

```suggestion
  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ coreutils ];
```
