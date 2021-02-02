From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] pythonPackages.pillow: add patches for CVE-2020-35653, CVE-2020-35654, CVE-2020-35655
Date: Tue, 02 Feb 2021 21:39:00 +0000
Message-ID: <111673.c772008931@nixpkgs.nixlore.dev>
In-Reply-To: <111673@nixpkgs.nixlore.dev>
References: <111673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111673#issuecomment-772008931
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold up on this - it looks like the critical test in question relies on an image - a binary section of the patch, which is not supported by `patch`, and in this case the test suite helpfully just skips the test if it can't find the image :roll_eyes: 

What is the suggested way of handling a patch with binary parts? Can always just use `fetchurl`...
