From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping: init at 0.90.63
Date: Wed, 19 Aug 2020 23:01:32 +0000
Message-ID: <95822.c676798050@nixpkgs.nixlore.dev>
In-Reply-To: <95822@nixpkgs.nixlore.dev>
References: <95822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95822#issuecomment-676798050
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need help!

1. The go binary don't run:

```
[davidak@gaming:/tmp/tmp.mviu5mrRYf]$ STATPING_DIR=/tmp/tmp.mviu5mrRYf /nix/store/8n4a8nh4xi2pcf1llr5agxxhpdiysmaz-statping-0.90.63/bin/cmd
FATA[0000] could not locate box "dist"                   type=cmd
```

probably because the assets are missing

2. The yarn stuff is builds, but i don't know if it should be like this: https://gist.github.com/davidak/8d5642c7d21385b58cd911d90a771bd5

3. I can `cp -r ${frontend}/libexec/statping/deps/statping source/dist`, but every other copy into that directory fails.

```
ls -la source/dist
total 524
dr-xr-xr-x 7 nixbld nixbld    380 Aug 19 22:38 .
drwxr-xr-x 3 nixbld nixbld    140 Aug 19 22:38 ..
-r--r--r-- 1 nixbld nixbld    274 Aug 19 22:38 .babelrc
-r--r--r-- 1 nixbld nixbld   1596 Aug 19 22:38 .eslintrc.json
-r--r--r-- 1 nixbld nixbld    214 Aug 19 22:38 .gitignore
-r--r--r-- 1 nixbld nixbld     52 Aug 19 22:38 .stylelintrc.json
-r--r--r-- 1 nixbld nixbld     73 Aug 19 22:38 babel.config.js
dr-xr-xr-x 2 nixbld nixbld    180 Aug 19 22:38 config
dr-xr-xr-x 6 nixbld nixbld    120 Aug 19 22:38 cypress
-r--r--r-- 1 nixbld nixbld    392 Aug 19 22:38 cypress.json
lrwxrwxrwx 1 nixbld nixbld     93 Aug 19 22:38 node_modules -> /nix/store/b09hxh9k2y53ldv4dcclbiyzamjg2p9i-statping-modules-0.1.0/deps/statping/node_modules
-r--r--r-- 1 nixbld nixbld   3653 Aug 19 22:38 package.json
dr-xr-xr-x 6 nixbld nixbld    220 Aug 19 22:38 public
dr-xr-xr-x 7 nixbld nixbld    320 Aug 19 22:38 src
lrwxrwxrwx 1 nixbld nixbld     13 Aug 19 22:38 statping -> deps/statping
dr-xr-xr-x 4 nixbld nixbld    140 Aug 19 22:38 test
-r--r--r-- 1 nixbld nixbld    509 Aug 19 22:38 vue.config.js
-r--r--r-- 1 nixbld nixbld    255 Aug 19 22:38 webpack.config.js
-r--r--r-- 1 nixbld nixbld 498984 Aug 19 22:38 yarn.lock

cp -r ${src}/frontend/src/assets/scss source/dist/
cp: cannot create directory 'source/dist/scss': Permission denied
```

4. The go build flags have no effect:

```
  # has no effect. binary still named cmd and `cmd version` empty
  buildFlagsArray = [
  "-tags=netgo"
  "-o statping"
  ''
    -ldflags='-X main.VERSION=${version} -X main.COMMIT=${version}'
  ''
  ];
```

These are the references i used:

https://github.com/statping/statping/blob/v0.90.63/Makefile
https://github.com/statping/statping/blob/v0.90.63/Dockerfile.base#L41
https://github.com/NixOS/nixpkgs/blob/fa4c4d5fe4e6eb92757b6037fb0eeaed8a3788d1/pkgs/servers/monitoring/prometheus/default.nix#L13
