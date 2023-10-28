From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 28 Oct 2023 05:36:03 +0000
Message-ID: <259040.c1783710003@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1783710003
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feature freeze is scheduled to be in exactly 1 week (2023-10-30). If you have any breaking changes you want to see in 23.11, feel free to request reviews and try to get them merged in time!

It may seem impatient (since I recently got reviews), but It's almost 2 days away from feature freeze and I would really like to see my PR merged (#257780). It's been in the works since the beginning of the month, and maintainers haven't responded for more than two weeks since I asked for reviews.

It introduces multiple blender versions to be included in nixpkgs, since Blender usually release a latest version, and LTS versions that are actively maintained for two years. 

This PR also includes a breaking change, where it removes `blender-with-packages` in favor of `blender.withPackages`, since the inputs are reworked and incompatible with the current usage of `blender-with-packages`. 

This change is important because previously, `blender-with-packages` doesn't provide a way to track the pythonPackages used, something like `blender-with-packages { packages = with blender.python.pkgs; [ bpycv ]; }`. This could be an issue with multiple blender versions, since different versions of blender could use different versions of python, depending on which [VFX reference platform](https://vfxplatform.com/) blender is tracking for that version.

Blender LTS versions lasts two years, so it's highly likely that two different versions of blender uses two different versions of python.

Another drawback of the current implementation is that users might use something like `blender-with-packages { packages = with python3.pythonPackages; [ bpycv ]; }`, which might not match blender's pythonPackage scope (blender 3.3 and 3.6 uses 3.10, future versions that track VFX reference CY2024 would use 3.11). 

My original plan is to point `blender-with-packages` to the latest version of `blender.withPackages`, but with this change, previous configurations wouldn't work with it anyway, so might as well remove it.

This PR reworks `blender-with-packages` to `blender.withPackges` - which can be used similar to how `python.withPackages` is used, and it's more specific to the version of blender used, for example `blenderVersions.blender_3_3.withPackages(ps: [ ps.bpycv ])`
