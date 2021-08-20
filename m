From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Fri, 20 Aug 2021 02:01:08 +0000
Message-ID: <126435.c902372389@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-902372389
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is really weird, but I'm not getting any issues with vulkan anymore, even with shuffling around the nvidia drivers im using and rebooting. It seems the ICD files in the FHS env are taken from `/run/opengl-driver` and `/run/opengl-driver-32` (please correct me if i'm wrong). For whatever reason, back when i first opened this PR i had issues but... no longer.
Note that i'm talking strictly about nvidia GPUs; i think users of AMD gpus that use the amdvlk driver will still have something to gain from this PR.

If there are actually no issues with nvidia GPUs, and other people aren't having any issues, I think i'll turn this PR solely into adding in support for amdvlk drivers, though im unsure if ICD files for those drivers also show up in `/run/opengl-driver` and/or `/usr/share/vulkan/icd.d` in the FHS env.

EDIT: just noticed #134556 after doing a cursory search for the term "steam". I think what I can make this PR into is changing the VK_ICD_FILENAMES line in the fhsenv itself to just use /run/opengl-driver directly. Depending on if the amdvlk driver makes its files available through `/run/opengl-driver` as well (i don't have an amd machine to check, and am unsure of how to check myself if possible), we could just add that path to the environment variable, and maybe even avoid pulling in amdvlk as a dependency.
