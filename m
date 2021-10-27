From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 27 Oct 2021 13:11:00 +0000
Message-ID: <140792.rc737450025@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r737450025
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test.nix b/pkgs/build-support/trivial-builders/test.nix
> @@ -38,11 +38,27 @@ nixosTest {
> [...]
> +      samplePaths = lib.unique (lib.attrValues sample);
> +      sampleText = pkgs.writeText "sample-text" (lib.concatStringsSep "\n" samplePaths);
> +      stringReferencesText =
> +        pkgs.writeStringReferencesToFile
> +          ((lib.concatMapStringsSep "fillertext"
> +            (d: "${d}")
> +            (lib.attrValues sample)) + ''
> +              STORE=/nix/store;\nsystemctl start bar-foo.service

```suggestion
              STORE=${builtins.storeDir};\nsystemctl start bar-foo.service
```

My bad.
