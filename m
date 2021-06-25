From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Fri, 25 Jun 2021 19:38:50 +0000
Message-ID: <127736.c868791608@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-868791608
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got to a new error, so I that means (I guess that the previous fix was alright)
Here is the new error
```
+ local visitedPkgs=''
                      ${pkgsBuildBuild+"${pkgsBuildBuild[@]}"} \
                      ^~
/nix/store/n9b1b7fj96y9750drm89zvs7m0pvq6sg-bootstrap-stage3-stdenv-darwin/setup:583: fatal: Array 'pkgsBuildBuild' can't be referred to as a scalar (without @ or *)
```

the problematic line being `${pkgsBuildBuild+"${pkgsBuildBuild[@]}"} \`
I think it was a fix for old bash when the array could be empty. I don't think this is needed anymore, so I'm going to go with just referencing the array like `"${pkgsBuildBuild[@]}"` and see what happens
