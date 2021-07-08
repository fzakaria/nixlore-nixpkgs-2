From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Thu, 08 Jul 2021 09:14:33 +0000
Message-ID: <129427.rc666016662@nixpkgs.nixlore.dev>
In-Reply-To: <129427.patch.81a35d655007@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.patch.81a35d655007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r666016662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -23,7 +21,7 @@ releaseTools.sourceTarball {
>      then builtins.substring 0 8 (nixpkgs.lastModifiedDate or nixpkgs.lastModified)
>      else toString nixpkgs.revCount}.${nixpkgs.shortRev or "dirty"}";
>  
> -  buildInputs = [ nix.out jq lib-tests pkgs.brotli ];
> +  buildInputs = with pkgs; [ nix.out jq lib-tests pkgs.brotli ];

```suggestion
  buildInputs = with pkgs; [ nix.out jq lib-tests brotli ];
```
