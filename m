From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Sun, 10 Sep 2023 14:36:17 +0000
Message-ID: <253879.c1712831404@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1712831404
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for the above `npm pack` issue is in #254420. If you do the above stuff and add a `postInstall` to wrap a bin since they don't specify one in the top-level `package.json` (or you can try to set `npmWorkspace = "packages/appium"` and maybe it'll automagically find it, but I'll let you test that) then your appium package should work with `buildNpmPackage` now
