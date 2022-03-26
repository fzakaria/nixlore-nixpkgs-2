From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: 1.2.7-0 -> 1.2.9.0
Date: Sat, 26 Mar 2022 14:52:55 +0000
Message-ID: <164903.rc835773277@nixpkgs.nixlore.dev>
In-Reply-To: <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
References: <164903@nixpkgs.nixlore.dev> <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164903#discussion_r835773277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -30,21 +31,28 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +      ${myPatchElf "opt/brother/scanner/brscan5/brsaneconfig5"}
> +      ${myPatchElf "opt/brother/scanner/brscan5/brscan_cnetconfig"}
> +      ${myPatchElf "opt/brother/scanner/brscan5/brscan_gnetconfig"}
> +
> +      for a in opt/brother/scanner/brscan5/*.so.* opt/brother/scanner/brscan5/brscan_[cg]netconfig; do
> +        if ! test -L $a; then
> +          patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $a

```suggestion
      for file in opt/brother/scanner/brscan5/*.so.* opt/brother/scanner/brscan5/brscan_[cg]netconfig; do
        if ! test -L $file; then
          patchelf --set-rpath ${lib.makeLibraryPath buildInputs} $file
```
