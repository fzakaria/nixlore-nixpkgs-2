From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: Propagate fuse3
Date: Fri, 13 Nov 2020 00:53:44 +0000
Message-ID: <103608.c726435302@nixpkgs.nixlore.dev>
In-Reply-To: <103608@nixpkgs.nixlore.dev>
References: <103608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103608#issuecomment-726435302
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `buildInputs` and `propagateBuildInputs` seem to be necessary. Without `buildInputs`, it fails to build:

> checking for fuse3 >= 3.2.1... no
configure: error: *** libfuse not found
builder for '/nix/store/jbsn5kasbdj96kk8njcmbhpdh53bc1p2-fuse-overlayfs-1.2.0.drv' failed with exit code 1
error: build of '/nix/store/jbsn5kasbdj96kk8njcmbhpdh53bc1p2-fuse-overlayfs-1.2.0.drv' failed

I've changed the commit.
