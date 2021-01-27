From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 22:10:31 +0000
Message-ID: <100655.c768612102@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768612102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you prototype this by using the path `/var/cache/ldconfig/ld.so.cache` (borrowed from Clear Linux), then you will not need to patch pressure-vessel or libcapsule, because I already taught them about that path.

If someone wants to play around with this, (I don't have the free time :( ). Here's some nix to help you out.

```
  # add to let bindings in steam/fhsenv.nix
  ldConfPaths = ldPath ++ [ "/run/opengl-driver" "/usr/local" ]; # might be optional, but will include video drivers
  mkLdConf = paths:
    lib.concatStringsSep "\n" (map (path: (lib.getLib path) + "/lib") (lib.filter (x: x != null) paths));
  ldConf = writeText "ld.so.conf" (mkLdConf ldConfPaths);
...

  # add to run bash script
  mkdir -p /var/cache/ldconfig/
  ldconfig -f ${ldConf} -C /var/cache/ldconfig/ld.so.cache
  ```
build new steam with changes:
```
nix-build -A steam
```
test changes
```
./result/bin/steam
```
