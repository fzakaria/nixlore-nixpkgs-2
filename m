From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale 3.1.0 fails to build on ZFS
Date: Tue, 04 Jan 2022 21:20:15 +0000
Message-ID: <153473.c1005178774@nixpkgs.nixlore.dev>
In-Reply-To: <153473@nixpkgs.nixlore.dev>
References: <153473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153473#issuecomment-1005178774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The renameat2 syscall used [here](https://github.com/Kozea/Radicale/blob/v3.1.0/radicale/pathutils.py#L179) isn't (fully?) supported by ZFS: https://github.com/openzfs/zfs/issues/2256
I'm not sure how that relates to this issue only occurring with `nix-build`, I guess it's related to the sandbox.
