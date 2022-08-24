From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vid-stab: 1.1.0 -> unstable-2022-05-30, fix linking against it with clang
Date: Wed, 24 Aug 2022 01:27:42 +0000
Message-ID: <188087.c1225063912@nixpkgs.nixlore.dev>
In-Reply-To: <188087@nixpkgs.nixlore.dev>
References: <188087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188087#issuecomment-1225063912
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW:

https://github.com/NixOS/nixpkgs/pull/188087#issuecomment-1224966434

> 7 packages failed to build:

These are broken-by-default due to needing manually fetched src:
 
 * obs-studio-plugins.obs-ndi (needs NDI sdk src)
 * pixinsight (needs pixinsight src)

These were already broken:
 
* corrscope (needs attrs version constraint removal/expansion, like https://github.com/NixOS/nixpkgs/pull/187185)
* python310Packages.dm-sonnet (`ERROR: No matching distribution found for etils[epath]`, likely a similar constraint issue)
* python310Packages.tensorflow-datasets (dep missing due to above dm-sonnet failure)
* python39Packages.dm-sonnet (same as python310)
* python39Packages.tensorflow-datasets (same as python310)
