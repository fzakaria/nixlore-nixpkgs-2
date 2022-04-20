From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: Enabling optimisations as documented leads to duplicated packages when pulling in aiohttp or filelock
Date: Wed, 20 Apr 2022 19:05:39 +0000
Message-ID: <163639.c1104352200@nixpkgs.nixlore.dev>
In-Reply-To: <163639@nixpkgs.nixlore.dev>
References: <163639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163639#issuecomment-1104352200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interpreters have an attribute
```
pythonForBuild = pythonOnBuildForHost.override { inherit packageOverrides; self = pythonForBuild; };
```
and
```
pythonOnBuildForHost = pkgsBuildHost.${pythonAttr};
```
which picks up the build for host interpreter from the spliced package set. In other words, the only way to override correctly is by using an overlay.

Nixpkgs at e1212c4c2812e92d1c7cbed63eb0e417de89a430 and file `python.nix`:
```nix
with import ./. {};

let
  python = python3.override {
    reproducibleBuild = true;
    enableOptimizations = false;
    rebuildBytecode = false;
    enableLTO = false;
    self = python;
  };
in { inherit python; }
```

```sh
[freddy@fr-yoga:~/code/nixpkgs]$ nix-build python.nix -A python                          
/nix/store/i7sapm6pi7323l730kjf54aap7r3awr0-python3-3.9.12

[freddy@fr-yoga:~/code/nixpkgs]$ nix-build python.nix -A python.pythonForBuild
/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12

[freddy@fr-yoga:~/code/nixpkgs]$ nix-build -A python3
/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12

[freddy@fr-yoga:~/code/nixpkgs]$ nix-build -A python3.pythonForBuild
/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12
```
