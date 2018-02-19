From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 19 Feb 2018 08:11:04 +0000
Message-ID: <191128.c1246030369@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's `--unpack`, as documented for `nix-prefetch-url`.
```
$ nix-prefetch-url --unpack https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.tar.gz

unpacking...
path is '/nix/store/74r3qzg6slx4x9lc4v1yvrr7vzjqig3m-1f795f9f44607cc5bec70d1300150bfefcef2aae.tar.gz'
1i2yxndxb6yc9l6c99pypbd92lfq5aac4klq7y2v93c9qvx2cgpc

$ nix-prefetch-url --unpack https://github.com/NixOS/nix/archive/1f795f9f44607cc5bec70d1300150bfefcef2aae.zip
unpacking...
path is '/nix/store/560ws6c0pxr1g67hqpm7w490y1045l31-1f795f9f44607cc5bec70d1300150bfefcef2aae.zip'
1i2yxndxb6yc9l6c99pypbd92lfq5aac4klq7y2v93c9qvx2cgpc
```

The hash `04yri911rj9j19qqqn6m82266fl05pz98inasni0vxr1cf1gdgv9` is wrong.  The `fetchFromGitHub` call above only works with the hash output above (tested now).
