From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchhelfHook: call addToDepCache recursive
Date: Tue, 02 Nov 2021 19:30:26 +0000
Message-ID: <144270.c958102995@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270#issuecomment-958102995
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at least compilers only look for libs in /lib

makes sense, packages want to hide "private" libraries
for example `nwjs` has

```
./share/nwjs/lib/libnode.so
./share/nwjs/lib/libffmpeg.so
./share/nwjs/swiftshader/libEGL.so
./share/nwjs/swiftshader/libGLESv2.so
```

these should not be used to satisfy dependencies,
instead, use the original packages: node, ffmpeg, libglvnd, ...
