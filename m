From: "mlazowik" <mlazowik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postcss-cli fails to start, unable to find postcss package
Date: Fri, 25 Feb 2022 22:59:41 +0000
Message-ID: <145618.c1051339960@nixpkgs.nixlore.dev>
In-Reply-To: <145618@nixpkgs.nixlore.dev>
References: <145618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145618#issuecomment-1051339960
X-GitHub-Login: mlazowik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~]$ cat /nix/store/r5mxrik0kryxx0k8msk0kw4ajqbc8dkb-postcss-cli-9.1.0/bin/postcss 
#! /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e
export NODE_PATH='/nix/store/cqfyz9nvpvhanbj58mh204rjfhaks29k-postcss-8.4.5/lib/node_modules'${NODE_PATH:+':'}$NODE_PATH
export NODE_PATH='/nix/store/vkiynyr2qrgfa027kzcs6j93ay049hji-autoprefixer-10.4.0/lib/node_modules'${NODE_PATH:+':'}$NODE_PATH
exec -a "$0" "/nix/store/r5mxrik0kryxx0k8msk0kw4ajqbc8dkb-postcss-cli-9.1.0/bin/.postcss-wrapped"  "$@"
```

`esm` does not support `NODE_PATH`, see https://github.com/nodejs/node-eps/blob/master/002-es-modules.md#432-removal-of-non-local-dependencies
