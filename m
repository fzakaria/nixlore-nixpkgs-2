From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Fri, 08 Sep 2023 20:07:00 +0000
Message-ID: <254028.c1712167776@nixpkgs.nixlore.dev>
In-Reply-To: <254028@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#issuecomment-1712167776
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the cmake files are now correctly found by other derivations but the cmake files list the `include` directories of the `hdf5.dev` output, while the cmake files are part of the `hdf.out` output

Yeah, usually cmake files should be in the .dev output. This might be as easy as `moveToOutput [...] "${!outputDev}"` but might get complicated if the cmake files self-reference using absolute paths. Alternatively there might be a way to specify the directory to which cmake files should be installed, so no post-install fixup is needed.
