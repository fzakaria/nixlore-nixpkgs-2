From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Wed, 02 Dec 2020 02:22:05 +0000
Message-ID: <93196.rc533851937@nixpkgs.nixlore.dev>
In-Reply-To: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.patch.88613862a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r533851937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -57,7 +60,6 @@ pinentryMkDerivation rec {
>    dontWrapQtApps = true;
>  
>    patches = [
> -    ./autoconf-ar.patch

Actually, without this patch, cross-compilation (`pkgsCross.aarch64-multiplatform.pinentry`) fails:

```
/nix/store/pmrhk324fkidrm5ffd5jckb21s9zys6r-bash-4.4-p23/bin/bash: ar: command not found
```

cc @nspin who added it in https://github.com/NixOS/nixpkgs/pull/68889
