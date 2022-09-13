From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wrangler2
Date: Tue, 13 Sep 2022 12:34:56 +0000
Message-ID: <176233.c1245349654@nixpkgs.nixlore.dev>
In-Reply-To: <176233@nixpkgs.nixlore.dev>
References: <176233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176233#issuecomment-1245349654
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now I remember why I didn't finish it. Wrangler2 requires at least Node.js v16.13.0, but `nodePackages` builds for v14. Trying to build for `nodePackages_latest` gives me a cache failure, which I think means one of the dependencies builds using different packages for newer versions of Node, but `node2nix` doesn't configure the version per-package, and so doesn't build a `node-packages.nix` listing the cache references for anything but the version provided. I remember trying to look into napalm last time as a result and wanted to try just building the package on its own (as node packages probably should), but couldn't figure it out.

Incidentally, I'm running back into napalm again due to other Node.js package issues with aws-cdk (which has a runtime node package dependency???), so not sure if that's better to pursue, or to build a one-time fix for this use-case.

EDIT: Added command output image. 
![image](https://user-images.githubusercontent.com/17628961/189902675-71f5c6c9-3586-4e56-9f98-c4c4b6b142a5.png)
