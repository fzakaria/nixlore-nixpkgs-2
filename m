From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: Allow clang build
Date: Sun, 01 Dec 2024 09:27:01 +0000
Message-ID: <195974.rc1864797651@nixpkgs.nixlore.dev>
In-Reply-To: <195974.patch.55918a034f2e@nixpkgs.nixlore.dev>
References: <195974@nixpkgs.nixlore.dev> <195974.patch.55918a034f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195974#discussion_r1864797651
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>      "PREFIX=\${out}"
>      "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
>      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +  ] ++ lib.optionals (!stdenv.cc.isGNU) [
> +    # Make unconditional next mass rebuild

```suggestion
```
Already targeting staging
