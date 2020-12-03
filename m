From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphviz: dot2gxl.1.gz symlink target is not consistent
Date: Thu, 03 Dec 2020 19:15:42 +0000
Message-ID: <104708.c738236370@nixpkgs.nixlore.dev>
In-Reply-To: <104708@nixpkgs.nixlore.dev>
References: <104708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104708#issuecomment-738236370
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this could be some race condition between the process that runs the `install-data-hook` and the process that replaced the manpages with their gzipped counterparts. However, it is unclear to me how/where the latter happens.

It was not a race condition, but the setupHook that compresses the manpages and adds symlinks (`compress-man-pages.sh`) had different behavior depending on the filesystem ordering. Proposed a fix in #105818.
