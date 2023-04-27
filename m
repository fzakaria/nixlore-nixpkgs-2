From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: Use fuse3 on Linux
Date: Thu, 27 Apr 2023 22:09:42 +0000
Message-ID: <228568.c1526597718@nixpkgs.nixlore.dev>
In-Reply-To: <228568@nixpkgs.nixlore.dev>
References: <228568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228568#issuecomment-1526597718
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could break darwin support of this package. Currently, we have

```
  fuse = lowPrio (if stdenv.isDarwin then macfuse-stubs else fusePackages.fuse_2);
  fuse3 = fusePackages.fuse_3;
```
