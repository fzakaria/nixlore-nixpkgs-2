From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Tue, 02 Aug 2022 13:54:43 +0000
Message-ID: <179396.rc935627254@nixpkgs.nixlore.dev>
In-Reply-To: <179396.patch.4f8178d5e39a@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev> <179396.patch.4f8178d5e39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#discussion_r935627254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -17,19 +18,31 @@
> [...]
>  
>        patch = fetchpatch {
>          name = "bcachefs-${commit}.diff";
>          url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${commit}&id2=v${lib.versions.majorMinor kernel.version}";
>          sha256 = diffHash;
> +
> +        postFetch = ''
> +          ${pkgs.buildPackages.patchutils}/bin/filterdiff -x 'a/block/bio.c' "$out" > "$tmpfile"

```suggestion
          filterdiff -x 'a/block/bio.c' "$out" > "$tmpfile"
```
that should be in stdenv
