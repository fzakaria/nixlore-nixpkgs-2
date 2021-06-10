From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 16:05:17 +0000
Message-ID: <126435.c858750027@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-858750027
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I just thought about it, this makes the nvidia and amd drivers a dependency of steam, so people with only an intel GPU will still need to download them (and both are not exactly tiny).

I am a bit surprised that setting `VK_ICD_FILENAMES` is necessary at all, especially since `/usr/share/vulkan/icd.d` should be the standard path where the Vulkan loader looks for driver icds (unless the patched nix version is running inside the fhsenv and is only looking in `/run/opengl-driver/share/vulkan/icd.d`?).

On a sidenote, I often set `VK_ICD_FILENAMES` when starting steam to test driver changes and that doesn’t work anymore as it now gets overwritten by the steam environment. (Admittedly, that is more of an edge case than normal usage.)
