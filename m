From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: introduce a gdalMinimal variant with a smaller closure size
Date: Tue, 15 Aug 2023 17:45:27 +0000
Message-ID: <249220.c1679351460@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220#issuecomment-1679351460
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The remaining list of dependencies, are they all required or you stopped grouping those? I imagine netcdf not to be a required dependency.

No, the ones I have now were just the really big easy wins from running `nix why-depends` a lot. :) If we can get even more size reduction, I'll keep trying!

EDIT: And actually, it was like -- Poppler, HDF and Arrow alone are a big chunk of that. The other stuff is more from a reliability POV (i.e. don't enable HEIF unless users ask for it)
