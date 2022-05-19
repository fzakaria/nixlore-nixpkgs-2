From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Thu, 19 May 2022 11:02:11 +0000
Message-ID: <172928.c1131548145@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1131548145
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got element-web working using `mkYarnPackage` following "15.17.6.2.2. mkYarnPackage" in the manual.

some other tweaks too, feel free to copy anything you like

https://github.com/NixOS/nixpkgs/commit/29a1879456057c734f5b4c783d35d0d462dd77d9

I had to change the lockfile with runCommand since yarn2nix doesn't let you change the lockfile in the preBuild part of the dependency fetching. Just means we do the same change before prefetching the hash.
This can be made cleaner by using something like `nix-build -E "with import ./. {}; element-web.yarnLock"` to get the same modified lock as within nix but that'd require changing the data in pin.json or playing around with overrides so I just went with the easy option.

---

Yeah the package json is read into eval here so its IFD: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L176

By the looks of it the usage of package json *within* eval is just for stuff like names and meta. So it'd be nice if it didn't do that, or at least had a way to turn that off. Then it'd work just fine :upside_down_face:
