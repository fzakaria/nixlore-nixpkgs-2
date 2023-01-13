From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 13 Jan 2023 17:25:14 +0000
Message-ID: <207893.c1382165291@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1382165291
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you describe in a bit more detail what the resolution process at runtime looks like? In particular, what happens when `LD_LIBRARY_PATH` is set.

the resolution cache added here is an additional source of `soname -> path` mappings that is visited between LD_LIBRARY_PATH and DT_RUNPATH. the patchelf changes look at DT_NEEDED and DT_RUNPATH to generate lookup results that are known to be positive and fixed (ie, not using glibc hwdeps) and bakes those results into an elf note. if a library were replaced through LD_LIBRARY_PATH then that replacement would be used, but changes to DT_RUNPATH would have to either rebuild or invalidate the resolution cache to remain valid. (the patchelf changes don't do this yet because it wasn't needed for testing)

**edit** the glibc default is to look first at LD_LIBRARY_PATH with its normal search algorithm (colon-separated list of dirs, hwcaps), then repeat the same on DT_RUNPATH if nothing was found. we just cache the results of the DT_RUNPATH lookup where we *know* that a specific path would be selected for a given needed soname (because hwcaps does not figure in the lookup but it is contained an runpath and thus *would* be found during the runpath lookup trial). this cache remains valid even when directories are appended to runpath or directories that don't contain any needed sonames are inserted anywhere, but it's better to just rebuild/nuke in all cases for consistency. stage1 currently collects libraries into an extra-utils drv *without* nuking the cache, leaving a few dead references around--but those don't hurt, since the failing lookups through the resolution cache aren't fatal. lookup proceeds with runpath and finds the moved libs just fine in that case.

> though I'm slightly worried about maintaining a non-trivial patch to glibc.

yeah, that's always a concern. luckily this one can just be dropped without losing *functionality*, just some performance. and the lookups themselves are pretty easy, in a part of the algorithm that's not all that likely to change very much. (although hwcaps did happen. hopefully that's the last one.)

> I wonder if upstream glibc might be interested in this...

that would be the ideal case! other systems (we know of guix or spack) could benefit from this too. even FHS distros could benefit, though not nearly as much (since the resolution cache only optimises lookups that are served from RUNPATH).
