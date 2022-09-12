From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix hip-config.cmake
Date: Mon, 12 Sep 2022 14:42:09 +0000
Message-ID: <190852.c1243847323@nixpkgs.nixlore.dev>
In-Reply-To: <190852@nixpkgs.nixlore.dev>
References: <190852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190852#issuecomment-1243847323
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered that approach in the beginning, but I found it easier to make (and debug) a patch with the exact changes required rather than trying to find the right substitution call. With some of these changes its quite hard to make a substitution that changes the right part without further contest. `${_IMPORT_PREFIX}/include` for example could be used to mean a number of different things; like the hip include directory, the rocm-runtime include directory, etc. Patches provide context so they can be used to more easily change the right thing. If you prefer it using substituteInPlace though, I can rewrite it. I feel that the result would be less robust against updates though (although the patch is already bound to fail considering that it contains some code that is bound to be removed soon as it looks like HIP is going through directory structure reorganization).

> Why couldn't you use substituteInPlace during postPatch to replace, for example, ${_IMPORT_PREFIX} with placeholder "out"?

Slightly unrelated to the question of replacing patches with substituteAll, but `_IMPORT_PREFIX` assumes that everything is in the rocm layout. The cmake file looks up different rocm parts from this variable, which need to be substituted by different nix paths.
