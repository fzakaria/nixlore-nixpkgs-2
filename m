From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-22.11 - iteration 2 - 2022-12-19
Date: Fri, 23 Dec 2022 10:39:26 +0000
Message-ID: <206838.rc1056232289@nixpkgs.nixlore.dev>
In-Reply-To: <206838.patch.a7a2489afd1a@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev> <206838.patch.a7a2489afd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838#discussion_r1056232289
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-8x1EW0jmfihM8gZxfMFwq2PL5P1/eagnk7dyKF54/bs=";
>    };
>  
> +  patches = [
> +    ./3.39.4-autoconf-CVE-2022-46908.patch

If we want this patch, I think sqlite-replication needs a fix to avoid breaking lxd.

```
building '/nix/store/zvghn9vwamgfkj870x68gm2and1l97yp-sqlite-3.27.2+replication3.drv'...
unpacking sources
unpacking source archive /nix/store/dicc11q3cwl8y7rn059f1rp6jp2bc7dx-source
source root is source
patching sources
applying patch /nix/store/gqmjcmy6dhrp1zcpn08fmby16d8dd03a-3.39.4-autoconf-CVE-2022-46908.patch
can't find file to patch at input line 8
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|adapted for preprocessed source files from upstream
|https://sqlite.org/src/vpatch?from=a60e56627fc0ef88&to=cefc032473ac5ad2
|
|diff --git a/shell.c b/shell.c
|index e66ae08..d423278 100644
|--- a/shell.c
|+++ b/shell.c
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
error: builder for '/nix/store/zvghn9vwamgfkj870x68gm2and1l97yp-sqlite-3.27.2+replication3.drv' failed with exit code 1;
       last 10 log lines:
       > |
       > |diff --git a/shell.c b/shell.c
       > |index e66ae08..d423278 100644
       > |--- a/shell.c
       > |+++ b/shell.c
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 2 out of 2 hunks ignored
       For full logs, run 'nix log /nix/store/zvghn9vwamgfkj870x68gm2and1l97yp-sqlite-3.27.2+replication3.drv'.
```
