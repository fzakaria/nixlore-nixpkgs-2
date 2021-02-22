From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dicom2nifti: 2.2.8 -> 2.2.12
Date: Mon, 22 Feb 2021 19:20:52 +0000
Message-ID: <114023.c783611907@nixpkgs.nixlore.dev>
In-Reply-To: <114023@nixpkgs.nixlore.dev>
References: <114023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114023#issuecomment-783611907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114023` at 03b885d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.dicom2nifti <https://gist.github.com/95fe82c9877469a8a62c0b8d1a4fe244>
- python38Packages.dicom2nifti <https://gist.github.com/67bac62aeab79a3366677ab25a1e79ba>
- python39Packages.dicom2nifti <https://gist.github.com/039ebdbd644e8485930ec64d380ac83f>

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- gdcm-3.0.8

Near pkgs/development/python-modules/dicom2nifti/default.nix:28:3:
```
   |
28 |   checkInputs = [ nose gdcm ];
   |   ^
```
Near pkgs/development/python-modules/dicom2nifti/default.nix:26:3:
```
   |
26 |   propagatedBuildInputs = [ gdcm nibabel numpy pydicom scipy ];
   |   ^
```
--------

Result of `nixpkgs-review pr 114023` at 77b1b20d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.dicom2nifti <https://gist.github.com/25508f1e36842deffbffc44aed43cac5>
- python38Packages.dicom2nifti <https://gist.github.com/a3b572e9ed5bb0dfee56fe686e36e6e9>
- python39Packages.dicom2nifti <https://gist.github.com/4da54afd66257be4840b366b93e98d8f>
