From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 17:09:49 +0000
Message-ID: <209371.rc1066052974@nixpkgs.nixlore.dev>
In-Reply-To: <209371.patch.88f36d269484@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev> <209371.patch.88f36d269484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#discussion_r1066052974
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1348,6 +1348,10 @@ showPhaseFooter() {
>  
>  
>  genericBuild() {
> +    # variable used by our gzip wrapper to add -n.
> +    # gzip is in common-path.nix and is added to nix-shell but we only want to change it's behaviour in nix builds. do not move to a setupHook in gzip.

Nit:

```suggestion
    # gzip is in common-path.nix and is added to nix-shell but we only want to change its behaviour in nix builds. do not move to a setupHook in gzip.
```
