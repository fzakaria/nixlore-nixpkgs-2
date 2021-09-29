From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 02:45:06 +0000
Message-ID: <139829.rc718110623@nixpkgs.nixlore.dev>
In-Reply-To: <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718110623
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility for RAR archives";
> +    homepage = "https://www.rarlab.com/";
> +    license = licenses.unfree;

According to license:

```
  3. The software's trial version may be freely distributed, with exceptions
     noted below, provided the distribution package is not modified in any way.

     a. Nobody may distribute separate parts of the package, with the exception
        of the UnRAR components, without written permission.

     b. The software's unlicensed trial version may not be distributed
        inside of any other software package without written permission.
        The software must remain in the original unmodified installation
        file for download without any barrier and conditions to the user
        such as collecting fees for the download or making the download
        conditional on the user giving his contact data.

     c. The unmodified installation file of WinRAR must be provided pure
        and unpaired. Any bundling is interdicted. In particular the use
        of any install or download software which is providing any kind
        of download bundles is prohibited unless granted by win.rar GmbH
        in written form.

     d. Hacks/cracks, keys or key generators may not be included, pointed to
        or referred to by the distributor of the trial version.

     e. In case of violation of the precedent conditions the allowance
        lapses immediately and automatically.
```

Considering that the software must be distributed without modifications (and we need to do modifications because `patchelf`), this is probably a similar case as NVIDIA drivers so I am setting the license to `unfree` (disallowing binary distribution).
