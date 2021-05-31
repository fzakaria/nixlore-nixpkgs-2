From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenColorIO is missing many executables
Date: Mon, 31 May 2021 08:34:14 +0000
Message-ID: <125049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125049
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing OpenColorIO, I expect to be able to run the 9 executables listed [here](https://opencolorio.readthedocs.io/en/latest/guides/using_ocio/using_ocio.html#overview-ocioconvert) (and that are present [in the repo](https://github.com/AcademySoftwareFoundation/OpenColorIO/tree/master/src/apps)), namely:

- ociobakelut
- ociocheck
- ociochecklut
- ociomakeclf
- ociowrite
- ociolutimage
- ocioconvert
- ociodisplay
- ocioperf

However, when installing opencolorio (from unstable), I only have two executables ociobakelut and ociocheck.

**To Reproduce**
Steps to reproduce the behavior:
1. Install opencolorio
2. Tab complete `ocio`

**Expected behavior**
I expect all 9 executables to be present.

**Notify maintainers**

@goibhniu

-- EDIT --
In the version 1, there is actually less executables, but some of them are still missing `ociobakelut  ociocheck  ocioconvert  ociodisplay  ociolutimage`. But it may actually be simpler to directly package the v2?

-- EDIT2 --
I tried to add the openimageio dependency (it seems to be the reason why ocioconvert is not compiled. It seems to find the OIIO library/lincludes, but it complains about ILMBASE.
```
-- Found OIIO library /nix/store/0mpk1g58hj92dz9rjfgx91h7lbb1p1cq-openimageio-1.8.17/lib/libOpenImageIO.so
-- Found OIIO includes /nix/store/7dirap8vlqyzcxi39nm50s3xp6q73n2m-openimageio-1.8.17-dev/include
-- Ilmbase not found. Specify ILMBASE_PATH to locate it
-- Not building ocioconvert/ociolutimage. Requirement(s) found: OIIO:FALSE
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125049
