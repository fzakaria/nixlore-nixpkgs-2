From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: support hash parameter alongside sha256
Date: Fri, 05 Nov 2021 09:29:35 +0000
Message-ID: <144693.rc743504676@nixpkgs.nixlore.dev>
In-Reply-To: <144693.patch.5c2b1b6a2937@nixpkgs.nixlore.dev>
References: <144693@nixpkgs.nixlore.dev> <144693.patch.5c2b1b6a2937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144693#discussion_r743504676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -63,9 +63,9 @@ stdenvNoCC.mkDerivation {
>    nativeBuildInputs = [ git ]
>      ++ lib.optionals fetchLFS [ git-lfs ];
>  
> -  outputHashAlgo = "sha256";
> +  outputHashAlgo = if hash != "" then null else "sha256";
>    outputHashMode = "recursive";
> -  outputHash = sha256;
> +  outputHash = if hash != "" then hash else if sha256 != "" then sha256 else lib.fakeSha256;

```suggestion
  outputHash = if hash != "" then
    hash
  else if sha256 != "" then
    sha256
  else
    lib.fakeSha256;
```
